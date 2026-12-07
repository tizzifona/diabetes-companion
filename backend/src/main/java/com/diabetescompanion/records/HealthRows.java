package com.diabetescompanion.records;

import com.diabetescompanion.common.JsonValues;
import com.diabetescompanion.common.RecordChecks;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.util.Map;

public final class HealthRows {

  private HealthRows() {}

  @Entity
  @Table(name = "user_profiles")
  public static class UserProfileRow extends OwnedRecord {
    @Column(length = 200)
    public String displayName;

    @Column(nullable = false, length = 8)
    public String localeCode;

    @Column(nullable = false, length = 16)
    public String theme;

    @Column(nullable = false, length = 16)
    public String glucoseUnit;

    @Column(nullable = false, length = 32)
    public String insulinDoseUnit;

    @Override
    public void copyFrom(Map<String, Object> record) {
      displayName = JsonValues.limited(record, "displayName", 200);
      localeCode = JsonValues.requiredText(record, "localeCode");
      theme = JsonValues.requiredText(record, "theme");
      glucoseUnit = RecordChecks.glucoseUnit(JsonValues.requiredText(record, "glucoseUnit"));
      insulinDoseUnit = JsonValues.requiredText(record, "insulinDoseUnit");
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("displayName", displayName);
      record.put("localeCode", localeCode);
      record.put("theme", theme);
      record.put("glucoseUnit", glucoseUnit);
      record.put("insulinDoseUnit", insulinDoseUnit);
      return record;
    }
  }

  @Entity
  @Table(name = "diabetes_profiles")
  public static class DiabetesProfileRow extends OwnedRecord {
    @Column(nullable = false, length = 36)
    public String profileId;

    @Column(nullable = false, length = 32)
    public String mode;

    public java.time.LocalDateTime startDate;

    @Override
    public void copyFrom(Map<String, Object> record) {
      profileId = JsonValues.requiredText(record, "profileId");
      mode = JsonValues.requiredText(record, "mode");
      startDate = JsonValues.time(record, "startDate");
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("profileId", profileId);
      record.put("mode", mode);
      record.put("startDate", JsonValues.writeTime(startDate));
      return record;
    }
  }

  @Entity
  @Table(name = "pregnancy_profiles")
  public static class PregnancyRow extends OwnedRecord {
    @Column(nullable = false, length = 36)
    public String profileId;

    public java.time.LocalDateTime dueDate;

    @Column(nullable = false)
    public int postMealIntervalMinutes;

    @Column(length = 4000)
    public String notes;

    @Override
    public void copyFrom(Map<String, Object> record) {
      profileId = JsonValues.requiredText(record, "profileId");
      dueDate = JsonValues.time(record, "dueDate");
      postMealIntervalMinutes = JsonValues.requiredInt(record, "postMealIntervalMinutes");
      notes = JsonValues.limited(record, "notes", 4000);
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("profileId", profileId);
      record.put("dueDate", JsonValues.writeTime(dueDate));
      record.put("postMealIntervalMinutes", postMealIntervalMinutes);
      record.put("notes", notes);
      return record;
    }
  }

  @Entity
  @Table(name = "measurement_slots")
  public static class SlotRow extends OwnedRecord {
    @Column(nullable = false, length = 36)
    public String profileId;

    @Column(nullable = false, length = 200)
    public String label;

    @Column(nullable = false, length = 32)
    public String context;

    @Column(nullable = false)
    public int sortOrder;

    @Column(nullable = false)
    public boolean enabled;

    @Override
    public void copyFrom(Map<String, Object> record) {
      profileId = JsonValues.requiredText(record, "profileId");
      label = JsonValues.requiredText(record, "label");
      context = RecordChecks.glucoseContext(JsonValues.requiredText(record, "context"));
      sortOrder = JsonValues.requiredInt(record, "sortOrder");
      enabled = JsonValues.bool(record, "enabled", true);
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("profileId", profileId);
      record.put("label", label);
      record.put("context", context);
      record.put("sortOrder", sortOrder);
      record.put("enabled", enabled);
      return record;
    }
  }

  @Entity
  @Table(name = "glucose_readings")
  public static class GlucoseRow extends OwnedRecord {
    @Column(nullable = false, length = 36)
    public String profileId;

    @Column(nullable = false)
    public double value;

    @Column(nullable = false, length = 16)
    public String unit;

    @Column(nullable = false)
    public java.time.LocalDateTime recordedAt;

    @Column(nullable = false, length = 32)
    public String context;

    @Column(length = 200)
    public String customContext;

    @Column(length = 4000)
    public String notes;

    @Column(length = 36)
    public String mealId;

    @Column(length = 36)
    public String slotId;

    @Override
    public void copyFrom(Map<String, Object> record) {
      profileId = JsonValues.requiredText(record, "profileId");
      value = JsonValues.requiredNumber(record, "value");
      unit = RecordChecks.glucoseUnit(JsonValues.requiredText(record, "unit"));
      recordedAt = JsonValues.requiredTime(record, "recordedAt");
      context = RecordChecks.glucoseContext(JsonValues.requiredText(record, "context"));
      customContext = JsonValues.limited(record, "customContext", 200);
      notes = JsonValues.limited(record, "notes", 4000);
      mealId = JsonValues.text(record, "mealId");
      slotId = JsonValues.text(record, "slotId");
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("profileId", profileId);
      record.put("value", value);
      record.put("unit", unit);
      record.put("recordedAt", JsonValues.writeTime(recordedAt));
      record.put("context", context);
      record.put("customContext", customContext);
      record.put("notes", notes);
      record.put("mealId", mealId);
      record.put("slotId", slotId);
      return record;
    }
  }

  @Entity
  @Table(name = "insulin_types")
  public static class InsulinTypeRow extends OwnedRecord {
    @Column(nullable = false, length = 36)
    public String profileId;

    @Column(nullable = false, length = 200)
    public String name;

    @Column(length = 64)
    public String category;

    @Column(length = 4000)
    public String notes;

    @Override
    public void copyFrom(Map<String, Object> record) {
      profileId = JsonValues.requiredText(record, "profileId");
      name = JsonValues.requiredText(record, "name");
      category = JsonValues.limited(record, "category", 64);
      notes = JsonValues.limited(record, "notes", 4000);
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("profileId", profileId);
      record.put("name", name);
      record.put("category", category);
      record.put("notes", notes);
      return record;
    }
  }

  @Entity
  @Table(name = "insulin_events")
  public static class InsulinEventRow extends OwnedRecord {
    @Column(nullable = false, length = 36)
    public String profileId;

    @Column(nullable = false, length = 36)
    public String insulinTypeId;

    @Column(nullable = false)
    public double dose;

    @Column(nullable = false, length = 32)
    public String unit;

    @Column(nullable = false)
    public java.time.LocalDateTime recordedAt;

    @Column(length = 64)
    public String site;

    @Column(length = 4000)
    public String notes;

    @Override
    public void copyFrom(Map<String, Object> record) {
      profileId = JsonValues.requiredText(record, "profileId");
      insulinTypeId = JsonValues.requiredText(record, "insulinTypeId");
      dose = JsonValues.requiredNumber(record, "dose");
      unit = JsonValues.requiredText(record, "unit");
      recordedAt = JsonValues.requiredTime(record, "recordedAt");
      site = JsonValues.limited(record, "site", 64);
      notes = JsonValues.limited(record, "notes", 4000);
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("profileId", profileId);
      record.put("insulinTypeId", insulinTypeId);
      record.put("dose", dose);
      record.put("unit", unit);
      record.put("recordedAt", JsonValues.writeTime(recordedAt));
      record.put("site", site);
      record.put("notes", notes);
      return record;
    }
  }

  @Entity
  @Table(name = "meals")
  public static class MealRow extends OwnedRecord {
    @Column(nullable = false, length = 36)
    public String profileId;

    @Column(nullable = false)
    public java.time.LocalDateTime recordedAt;

    @Column(nullable = false, length = 200)
    public String label;

    @Column(length = 4000)
    public String foods;

    public Double carbohydrateGrams;

    @Column(length = 4000)
    public String notes;

    @Override
    public void copyFrom(Map<String, Object> record) {
      profileId = JsonValues.requiredText(record, "profileId");
      recordedAt = JsonValues.requiredTime(record, "recordedAt");
      label = JsonValues.requiredText(record, "label");
      foods = JsonValues.limited(record, "foods", 4000);
      carbohydrateGrams = JsonValues.number(record, "carbohydrateGrams");
      notes = JsonValues.limited(record, "notes", 4000);
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("profileId", profileId);
      record.put("recordedAt", JsonValues.writeTime(recordedAt));
      record.put("label", label);
      record.put("foods", foods);
      record.put("carbohydrateGrams", carbohydrateGrams);
      record.put("notes", notes);
      return record;
    }
  }

  @Entity
  @Table(name = "ketone_readings")
  public static class KetoneRow extends OwnedRecord {
    @Column(nullable = false, length = 36)
    public String profileId;

    @Column(nullable = false)
    public double value;

    @Column(nullable = false, length = 16)
    public String unit;

    @Column(nullable = false)
    public java.time.LocalDateTime recordedAt;

    @Column(length = 4000)
    public String notes;

    @Override
    public void copyFrom(Map<String, Object> record) {
      profileId = JsonValues.requiredText(record, "profileId");
      value = JsonValues.requiredNumber(record, "value");
      unit = RecordChecks.glucoseUnit(JsonValues.requiredText(record, "unit"));
      recordedAt = JsonValues.requiredTime(record, "recordedAt");
      notes = JsonValues.limited(record, "notes", 4000);
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("profileId", profileId);
      record.put("value", value);
      record.put("unit", unit);
      record.put("recordedAt", JsonValues.writeTime(recordedAt));
      record.put("notes", notes);
      return record;
    }
  }

  @Entity
  @Table(name = "reminders")
  public static class ReminderRow extends OwnedRecord {
    @Column(nullable = false, length = 36)
    public String profileId;

    @Column(nullable = false, length = 32)
    public String kind;

    @Column(nullable = false, length = 200)
    public String title;

    @Column(nullable = false)
    public int minutesFromMidnight;

    @Column(nullable = false)
    public int daysMask;

    @Column(nullable = false)
    public boolean enabled;

    @Column(nullable = false)
    public boolean paused;

    @Column(length = 10)
    public String acknowledgedOn;

    @Override
    public void copyFrom(Map<String, Object> record) {
      profileId = JsonValues.requiredText(record, "profileId");
      kind = JsonValues.requiredText(record, "kind");
      title = JsonValues.requiredText(record, "title");
      minutesFromMidnight = JsonValues.requiredInt(record, "minutesFromMidnight");
      daysMask = JsonValues.requiredInt(record, "daysMask");
      enabled = JsonValues.bool(record, "enabled", true);
      paused = JsonValues.bool(record, "paused", false);
      acknowledgedOn = JsonValues.text(record, "acknowledgedOn");
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("profileId", profileId);
      record.put("kind", kind);
      record.put("title", title);
      record.put("minutesFromMidnight", minutesFromMidnight);
      record.put("daysMask", daysMask);
      record.put("enabled", enabled);
      record.put("paused", paused);
      record.put("acknowledgedOn", acknowledgedOn);
      return record;
    }
  }

  @Entity
  @Table(name = "target_sets")
  public static class TargetRow extends OwnedRecord {
    @Column(nullable = false, length = 36)
    public String profileId;

    @Column(length = 32)
    public String context;

    @Column(nullable = false)
    public double low;

    @Column(nullable = false)
    public double high;

    @Column(nullable = false, length = 16)
    public String unit;

    @Column(nullable = false)
    public java.time.LocalDateTime effectiveFrom;

    public java.time.LocalDateTime effectiveTo;

    @Column(nullable = false, length = 2000)
    public String sourceNote;

    @Override
    public void copyFrom(Map<String, Object> record) {
      profileId = JsonValues.requiredText(record, "profileId");
      context = JsonValues.text(record, "context");
      low = JsonValues.requiredNumber(record, "low");
      high = JsonValues.requiredNumber(record, "high");
      unit = RecordChecks.glucoseUnit(JsonValues.requiredText(record, "unit"));
      effectiveFrom = JsonValues.requiredTime(record, "effectiveFrom");
      effectiveTo = JsonValues.time(record, "effectiveTo");
      sourceNote = JsonValues.requiredText(record, "sourceNote");
    }

    @Override
    public Map<String, Object> toRecord() {
      Map<String, Object> record = baseRecord();
      record.put("profileId", profileId);
      record.put("context", context);
      record.put("low", low);
      record.put("high", high);
      record.put("unit", unit);
      record.put("effectiveFrom", JsonValues.writeTime(effectiveFrom));
      record.put("effectiveTo", JsonValues.writeTime(effectiveTo));
      record.put("sourceNote", sourceNote);
      return record;
    }
  }
}
