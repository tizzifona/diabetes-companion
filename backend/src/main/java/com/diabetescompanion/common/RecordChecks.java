package com.diabetescompanion.common;

import java.time.Duration;
import java.time.LocalDateTime;
import java.util.Map;
import java.util.Set;

/// Entry checks shared with the phone. Bounds catch typing mistakes.
/// They are not target ranges and they are not treatment advice.
public final class RecordChecks {

  public static final Duration FUTURE_SKEW = Duration.ofMinutes(5);

  private static final Set<String> GLUCOSE_CONTEXTS =
      Set.of("fasting", "beforeMeal", "afterMeal", "bedtime", "custom");
  private static final Set<String> MODES = Set.of("type1", "type2", "gestational", "other");
  private static final Set<String> LOCALES = Set.of("en", "ru", "es", "uk");
  private static final Set<String> THEMES = Set.of("system", "light", "dark");
  private static final Set<String> REMINDER_KINDS = Set.of("glucose", "insulin", "meal", "ketone");

  private RecordChecks() {}

  public static void check(String entityType, Map<String, Object> record, LocalDateTime now) {
    switch (entityType) {
      case "user_profile" -> userProfile(record);
      case "diabetes_profile" -> diabetesProfile(record);
      case "pregnancy" -> pregnancy(record);
      case "slot" -> slot(record);
      case "glucose" -> glucose(record, now);
      case "insulin_type" -> insulinType(record);
      case "insulin_event" -> insulinEvent(record, now);
      case "meal" -> meal(record, now);
      case "ketone" -> ketone(record, now);
      case "reminder" -> reminder(record);
      case "target" -> target(record);
      default -> throw new ApiException(400, "invalid");
    }
  }

  public static String glucoseUnit(String raw) {
    return switch (raw) {
      case "mmolL", "mmol_l" -> "mmolL";
      case "mgDl", "mg_dl" -> "mgDl";
      default -> throw new ApiException(400, "invalid");
    };
  }

  public static String glucoseContext(String raw) {
    if (!GLUCOSE_CONTEXTS.contains(raw)) {
      throw new ApiException(400, "invalid");
    }
    return raw;
  }

  public static void userProfile(Map<String, Object> record) {
    String locale = JsonValues.requiredText(record, "localeCode");
    if (!LOCALES.contains(locale)) {
      throw new ApiException(400, "invalid");
    }
    String theme = JsonValues.requiredText(record, "theme");
    if (!THEMES.contains(theme)) {
      throw new ApiException(400, "invalid");
    }
    glucoseUnit(JsonValues.requiredText(record, "glucoseUnit"));
    String doseUnit = JsonValues.limited(record, "insulinDoseUnit", 32);
    if (doseUnit == null) {
      throw new ApiException(400, "required");
    }
    JsonValues.limited(record, "displayName", 200);
  }

  public static void diabetesProfile(Map<String, Object> record) {
    JsonValues.requiredText(record, "profileId");
    String mode = JsonValues.requiredText(record, "mode");
    if (!MODES.contains(mode)) {
      throw new ApiException(400, "invalid");
    }
  }

  public static void pregnancy(Map<String, Object> record) {
    JsonValues.requiredText(record, "profileId");
    int minutes = JsonValues.requiredInt(record, "postMealIntervalMinutes");
    if (minutes < 0 || minutes > 360) {
      throw new ApiException(400, "intervalRange");
    }
    JsonValues.limited(record, "notes", 4000);
  }

  public static void slot(Map<String, Object> record) {
    JsonValues.requiredText(record, "profileId");
    String label = JsonValues.limited(record, "label", 200);
    if (label == null) {
      throw new ApiException(400, "slotLabel");
    }
    glucoseContext(JsonValues.requiredText(record, "context"));
    JsonValues.requiredInt(record, "sortOrder");
  }

  public static void glucose(Map<String, Object> record, LocalDateTime now) {
    JsonValues.requiredText(record, "profileId");
    String unit = glucoseUnit(JsonValues.requiredText(record, "unit"));
    Double value = JsonValues.requiredNumber(record, "value");
    double min = "mmolL".equals(unit) ? 0.1 : 2;
    double max = "mmolL".equals(unit) ? 40 : 720;
    if (value < min || value > max) {
      throw new ApiException(400, "glucoseOutOfRange");
    }
    future(JsonValues.requiredTime(record, "recordedAt"), now);
    String context = glucoseContext(JsonValues.requiredText(record, "context"));
    if ("custom".equals(context) && JsonValues.limited(record, "customContext", 200) == null) {
      throw new ApiException(400, "customContext");
    }
    JsonValues.limited(record, "notes", 4000);
  }

  public static void insulinType(Map<String, Object> record) {
    JsonValues.requiredText(record, "profileId");
    if (JsonValues.limited(record, "name", 200) == null) {
      throw new ApiException(400, "typeName");
    }
    JsonValues.limited(record, "notes", 4000);
  }

  public static void insulinEvent(Map<String, Object> record, LocalDateTime now) {
    JsonValues.requiredText(record, "profileId");
    if (JsonValues.text(record, "insulinTypeId") == null) {
      throw new ApiException(400, "typeName");
    }
    Double dose = JsonValues.requiredNumber(record, "dose");
    if (dose <= 0 || dose > 300) {
      throw new ApiException(400, "doseOutOfRange");
    }
    if (JsonValues.limited(record, "unit", 32) == null) {
      throw new ApiException(400, "required");
    }
    future(JsonValues.requiredTime(record, "recordedAt"), now);
    JsonValues.limited(record, "notes", 4000);
  }

  public static void meal(Map<String, Object> record, LocalDateTime now) {
    JsonValues.requiredText(record, "profileId");
    if (JsonValues.limited(record, "label", 200) == null) {
      throw new ApiException(400, "mealLabel");
    }
    Double carbs = JsonValues.number(record, "carbohydrateGrams");
    if (carbs != null && (carbs < 0 || carbs > 1000)) {
      throw new ApiException(400, "carbsOutOfRange");
    }
    future(JsonValues.requiredTime(record, "recordedAt"), now);
    JsonValues.limited(record, "notes", 4000);
    JsonValues.limited(record, "foods", 4000);
  }

  public static void ketone(Map<String, Object> record, LocalDateTime now) {
    JsonValues.requiredText(record, "profileId");
    String unit = glucoseUnit(JsonValues.requiredText(record, "unit"));
    if (!"mmolL".equals(unit)) {
      throw new ApiException(400, "invalid");
    }
    Double value = JsonValues.requiredNumber(record, "value");
    if (value < 0 || value > 10) {
      throw new ApiException(400, "ketoneOutOfRange");
    }
    future(JsonValues.requiredTime(record, "recordedAt"), now);
    JsonValues.limited(record, "notes", 4000);
  }

  public static void reminder(Map<String, Object> record) {
    JsonValues.requiredText(record, "profileId");
    String kind = JsonValues.requiredText(record, "kind");
    if (!REMINDER_KINDS.contains(kind)) {
      throw new ApiException(400, "invalid");
    }
    if (JsonValues.limited(record, "title", 200) == null) {
      throw new ApiException(400, "reminderTitle");
    }
    int minutes = JsonValues.requiredInt(record, "minutesFromMidnight");
    if (minutes < 0 || minutes >= 24 * 60) {
      throw new ApiException(400, "reminderTime");
    }
    int days = JsonValues.requiredInt(record, "daysMask");
    if (days <= 0 || days > 127) {
      throw new ApiException(400, "reminderDays");
    }
    String acknowledged = JsonValues.text(record, "acknowledgedOn");
    if (acknowledged != null && !acknowledged.matches("\\d{4}-\\d{2}-\\d{2}")) {
      throw new ApiException(400, "invalid");
    }
  }

  public static void target(Map<String, Object> record) {
    JsonValues.requiredText(record, "profileId");
    String context = JsonValues.text(record, "context");
    if (context != null) {
      glucoseContext(context);
    }
    Double low = JsonValues.requiredNumber(record, "low");
    Double high = JsonValues.requiredNumber(record, "high");
    if (low <= 0 || high <= 0 || low >= high) {
      throw new ApiException(400, "targetOrder");
    }
    glucoseUnit(JsonValues.requiredText(record, "unit"));
    JsonValues.requiredTime(record, "effectiveFrom");
    if (JsonValues.limited(record, "sourceNote", 2000) == null) {
      throw new ApiException(400, "targetSource");
    }
  }

  public static void future(LocalDateTime recordedAt, LocalDateTime now) {
    if (recordedAt.isAfter(now.plus(FUTURE_SKEW))) {
      throw new ApiException(400, "futureTime");
    }
  }
}
