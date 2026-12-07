package com.diabetescompanion.records;

import com.diabetescompanion.common.ApiException;
import com.diabetescompanion.records.HealthRows.DiabetesProfileRow;
import com.diabetescompanion.records.HealthRows.GlucoseRow;
import com.diabetescompanion.records.HealthRows.InsulinEventRow;
import com.diabetescompanion.records.HealthRows.InsulinTypeRow;
import com.diabetescompanion.records.HealthRows.KetoneRow;
import com.diabetescompanion.records.HealthRows.MealRow;
import com.diabetescompanion.records.HealthRows.PregnancyRow;
import com.diabetescompanion.records.HealthRows.ReminderRow;
import com.diabetescompanion.records.HealthRows.SlotRow;
import com.diabetescompanion.records.HealthRows.TargetRow;
import com.diabetescompanion.records.HealthRows.UserProfileRow;

public enum RecordKind {
  USER_PROFILE("user_profile", UserProfileRow.class),
  DIABETES_PROFILE("diabetes_profile", DiabetesProfileRow.class),
  PREGNANCY("pregnancy", PregnancyRow.class),
  SLOT("slot", SlotRow.class),
  GLUCOSE("glucose", GlucoseRow.class),
  INSULIN_TYPE("insulin_type", InsulinTypeRow.class),
  INSULIN_EVENT("insulin_event", InsulinEventRow.class),
  MEAL("meal", MealRow.class),
  KETONE("ketone", KetoneRow.class),
  REMINDER("reminder", ReminderRow.class),
  TARGET("target", TargetRow.class);

  private final String wireName;
  private final Class<? extends OwnedRecord> entity;

  RecordKind(String wireName, Class<? extends OwnedRecord> entity) {
    this.wireName = wireName;
    this.entity = entity;
  }

  public String wireName() {
    return wireName;
  }

  public Class<? extends OwnedRecord> entity() {
    return entity;
  }

  public OwnedRecord newRow() {
    try {
      return entity.getDeclaredConstructor().newInstance();
    } catch (ReflectiveOperationException exception) {
      throw new IllegalStateException(exception);
    }
  }

  public static RecordKind fromWire(String wireName) {
    for (RecordKind kind : values()) {
      if (kind.wireName.equals(wireName)) {
        return kind;
      }
    }
    throw new ApiException(400, "invalid");
  }
}
