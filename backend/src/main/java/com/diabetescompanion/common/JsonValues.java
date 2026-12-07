package com.diabetescompanion.common;

import java.time.LocalDateTime;
import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import java.time.format.DateTimeParseException;
import java.util.Map;

public final class JsonValues {

  private JsonValues() {}

  public static String text(Map<String, Object> record, String key) {
    if (record == null || record.get(key) == null) {
      return null;
    }
    String value = record.get(key).toString().trim();
    return value.isEmpty() ? null : value;
  }

  public static String requiredText(Map<String, Object> record, String key) {
    String value = text(record, key);
    if (value == null) {
      throw new ApiException(400, "required");
    }
    return value;
  }

  public static String limited(Map<String, Object> record, String key, int max) {
    String value = text(record, key);
    if (value != null && value.length() > max) {
      throw new ApiException(400, "too_long");
    }
    return value;
  }

  public static Double number(Map<String, Object> record, String key) {
    if (record == null || record.get(key) == null) {
      return null;
    }
    Object raw = record.get(key);
    if (raw instanceof Number value) {
      return value.doubleValue();
    }
    try {
      return Double.valueOf(raw.toString().trim().replace(',', '.'));
    } catch (NumberFormatException exception) {
      throw new ApiException(400, "notANumber");
    }
  }

  public static Double requiredNumber(Map<String, Object> record, String key) {
    Double value = number(record, key);
    if (value == null || value.isNaN() || value.isInfinite()) {
      throw new ApiException(400, "notANumber");
    }
    return value;
  }

  public static int requiredInt(Map<String, Object> record, String key) {
    Double value = requiredNumber(record, key);
    if (value.doubleValue() != Math.rint(value)) {
      throw new ApiException(400, "notANumber");
    }
    return value.intValue();
  }

  public static boolean bool(Map<String, Object> record, String key, boolean fallback) {
    if (record == null || record.get(key) == null) {
      return fallback;
    }
    Object raw = record.get(key);
    if (raw instanceof Boolean value) {
      return value;
    }
    return Boolean.parseBoolean(raw.toString());
  }

  public static LocalDateTime time(Map<String, Object> record, String key) {
    String value = text(record, key);
    if (value == null) {
      return null;
    }
    try {
      return OffsetDateTime.parse(value).withOffsetSameInstant(ZoneOffset.UTC).toLocalDateTime();
    } catch (DateTimeParseException ignored) {
      try {
        return LocalDateTime.parse(value);
      } catch (DateTimeParseException exception) {
        throw new ApiException(400, "notATime");
      }
    }
  }

  public static LocalDateTime requiredTime(Map<String, Object> record, String key) {
    LocalDateTime value = time(record, key);
    if (value == null) {
      throw new ApiException(400, "required");
    }
    return value;
  }

  public static String writeTime(LocalDateTime value) {
    if (value == null) {
      return null;
    }
    return value.atOffset(ZoneOffset.UTC).toString();
  }
}
