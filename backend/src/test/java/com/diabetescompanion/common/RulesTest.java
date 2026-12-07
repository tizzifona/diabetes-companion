package com.diabetescompanion.common;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.util.HashMap;
import java.util.Map;
import org.junit.jupiter.api.Test;

class RulesTest {

  @Test
  void versionDecisionNeverOverwritesAMismatch() {
    assertEquals(VersionRules.INSERT, VersionRules.decide(null, 0));
    assertEquals(VersionRules.UPDATE, VersionRules.decide(2, 2));
    assertEquals(VersionRules.CONFLICT, VersionRules.decide(2, 1));
  }

  @Test
  void auditLineNamesTheRecordAndNotTheMeasurement() {
    String line = SyncAudit.line("glucose", "11111111-1111-1111-1111-111111111111", "inserted");
    assertEquals("record glucose 11111111-1111-1111-1111-111111111111 inserted", line);
    assertFalse(line.contains("5.6"));
  }

  @Test
  void glucoseBoundsMatchThePhone() {
    LocalDateTime now = LocalDateTime.now(ZoneOffset.UTC);
    RecordChecks.glucose(reading(5.6, "mmolL", now.minusHours(1), "fasting", null), now);
    RecordChecks.glucose(reading(0.1, "mmol_l", now, "beforeMeal", null), now);
    RecordChecks.glucose(reading(720, "mg_dl", now, "custom", "lab"), now);
    assertEquals("glucoseOutOfRange", reject(reading(0, "mmolL", now, "fasting", null), now));
    assertEquals("glucoseOutOfRange", reject(reading(41, "mmolL", now, "fasting", null), now));
    assertEquals("customContext", reject(reading(5, "mmolL", now, "custom", null), now));
    assertEquals("futureTime", reject(reading(5, "mmolL", now.plusMinutes(6), "fasting", null), now));
  }

  @Test
  void otherEntryBoundsMatchThePhone() {
    LocalDateTime now = LocalDateTime.now(ZoneOffset.UTC);
    Map<String, Object> dose = new HashMap<>();
    dose.put("profileId", "profile");
    dose.put("insulinTypeId", "type");
    dose.put("dose", 0);
    dose.put("unit", "IU");
    dose.put("recordedAt", now.toString());
    assertEquals("doseOutOfRange", issue(() -> RecordChecks.insulinEvent(dose, now)));

    Map<String, Object> ketone = new HashMap<>();
    ketone.put("profileId", "profile");
    ketone.put("value", 10.1);
    ketone.put("unit", "mmolL");
    ketone.put("recordedAt", now.toString());
    assertEquals("ketoneOutOfRange", issue(() -> RecordChecks.ketone(ketone, now)));

    Map<String, Object> target = new HashMap<>();
    target.put("profileId", "profile");
    target.put("low", 4);
    target.put("high", 8);
    target.put("unit", "mmolL");
    target.put("effectiveFrom", now.toString());
    target.put("sourceNote", " ");
    assertEquals("targetSource", issue(() -> RecordChecks.target(target)));

    Map<String, Object> reminder = new HashMap<>();
    reminder.put("profileId", "profile");
    reminder.put("kind", "insulin");
    reminder.put("title", "Morning");
    reminder.put("minutesFromMidnight", 1440);
    reminder.put("daysMask", 127);
    assertEquals("reminderTime", issue(() -> RecordChecks.reminder(reminder)));
  }

  private static Map<String, Object> reading(
      double value, String unit, LocalDateTime when, String context, String custom) {
    Map<String, Object> record = new HashMap<>();
    record.put("profileId", "profile");
    record.put("value", value);
    record.put("unit", unit);
    record.put("recordedAt", when.toString());
    record.put("context", context);
    record.put("customContext", custom);
    return record;
  }

  private static String reject(Map<String, Object> record, LocalDateTime now) {
    return issue(() -> RecordChecks.glucose(record, now));
  }

  private static String issue(Runnable check) {
    ApiException exception = assertThrows(ApiException.class, check::run);
    return exception.issue();
  }
}
