import 'profile.dart';

enum GlucoseContext {
  fasting,
  beforeMeal,
  afterMeal,
  bedtime,
  custom;

  static GlucoseContext parse(String raw) {
    return GlucoseContext.values.firstWhere(
      (context) => context.name == raw,
      orElse: () => GlucoseContext.custom,
    );
  }
}

enum SyncState {
  pending,
  synced,
  conflict;

  static SyncState parse(String raw) {
    return SyncState.values.firstWhere(
      (state) => state.name == raw,
      orElse: () => SyncState.pending,
    );
  }
}

enum ReminderKind {
  glucose,
  insulin,
  meal,
  ketone;

  static ReminderKind parse(String raw) {
    return ReminderKind.values.firstWhere(
      (kind) => kind.name == raw,
      orElse: () => ReminderKind.glucose,
    );
  }
}

class GlucoseReading {
  const GlucoseReading({
    required this.id,
    required this.profileId,
    required this.value,
    required this.unit,
    required this.recordedAt,
    required this.context,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.customContext,
    this.notes,
    this.mealId,
    this.slotId,
    this.syncState = SyncState.pending,
    this.deleted = false,
  });

  final String id;
  final String profileId;
  final double value;
  final GlucoseUnit unit;
  final DateTime recordedAt;
  final GlucoseContext context;
  final String? customContext;
  final String? notes;
  final String? mealId;
  final String? slotId;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SyncState syncState;
  final bool deleted;

  Map<String, Object?> toJson() => {
    'id': id,
    'profileId': profileId,
    'value': value,
    'unit': unit.name,
    'recordedAt': recordedAt.toUtc().toIso8601String(),
    'context': context.name,
    'customContext': customContext,
    'notes': notes,
    'mealId': mealId,
    'slotId': slotId,
    'version': version,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
    'syncState': syncState.name,
    'deleted': deleted,
  };
}

class InsulinType {
  const InsulinType({
    required this.id,
    required this.profileId,
    required this.name,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.category,
    this.notes,
    this.syncState = SyncState.pending,
    this.deleted = false,
  });

  final String id;
  final String profileId;
  final String name;
  final String? category;
  final String? notes;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SyncState syncState;
  final bool deleted;

  Map<String, Object?> toJson() => {
    'id': id,
    'profileId': profileId,
    'name': name,
    'category': category,
    'notes': notes,
    'version': version,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
    'syncState': syncState.name,
    'deleted': deleted,
  };
}

class InsulinEvent {
  const InsulinEvent({
    required this.id,
    required this.profileId,
    required this.insulinTypeId,
    required this.dose,
    required this.unit,
    required this.recordedAt,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.site,
    this.notes,
    this.syncState = SyncState.pending,
    this.deleted = false,
  });

  final String id;
  final String profileId;
  final String insulinTypeId;
  final double dose;
  final String unit;
  final DateTime recordedAt;
  final String? site;
  final String? notes;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SyncState syncState;
  final bool deleted;

  Map<String, Object?> toJson() => {
    'id': id,
    'profileId': profileId,
    'insulinTypeId': insulinTypeId,
    'dose': dose,
    'unit': unit,
    'recordedAt': recordedAt.toUtc().toIso8601String(),
    'site': site,
    'notes': notes,
    'version': version,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
    'syncState': syncState.name,
    'deleted': deleted,
  };
}

class Meal {
  const Meal({
    required this.id,
    required this.profileId,
    required this.recordedAt,
    required this.label,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.foods,
    this.carbohydrateGrams,
    this.notes,
    this.syncState = SyncState.pending,
    this.deleted = false,
  });

  final String id;
  final String profileId;
  final DateTime recordedAt;
  final String label;
  final String? foods;
  final double? carbohydrateGrams;
  final String? notes;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SyncState syncState;
  final bool deleted;

  Map<String, Object?> toJson() => {
    'id': id,
    'profileId': profileId,
    'recordedAt': recordedAt.toUtc().toIso8601String(),
    'label': label,
    'foods': foods,
    'carbohydrateGrams': carbohydrateGrams,
    'notes': notes,
    'version': version,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
    'syncState': syncState.name,
    'deleted': deleted,
  };
}

class KetoneReading {
  const KetoneReading({
    required this.id,
    required this.profileId,
    required this.value,
    required this.recordedAt,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.unit = 'mmol_l',
    this.notes,
    this.syncState = SyncState.pending,
    this.deleted = false,
  });

  final String id;
  final String profileId;
  final double value;
  final String unit;
  final DateTime recordedAt;
  final String? notes;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SyncState syncState;
  final bool deleted;

  Map<String, Object?> toJson() => {
    'id': id,
    'profileId': profileId,
    'value': value,
    'unit': unit,
    'recordedAt': recordedAt.toUtc().toIso8601String(),
    'notes': notes,
    'version': version,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
    'syncState': syncState.name,
    'deleted': deleted,
  };
}

class Reminder {
  const Reminder({
    required this.id,
    required this.profileId,
    required this.kind,
    required this.title,
    required this.minutesFromMidnight,
    required this.daysMask,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.enabled = true,
    this.paused = false,
    this.acknowledgedOn,
    this.syncState = SyncState.pending,
    this.deleted = false,
  });

  final String id;
  final String profileId;
  final ReminderKind kind;
  final String title;
  final int minutesFromMidnight;
  final int daysMask;
  final bool enabled;
  final bool paused;
  final String? acknowledgedOn;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SyncState syncState;
  final bool deleted;

  bool includesWeekday(int dateTimeWeekday) {
    final index = dateTimeWeekday - 1;
    if (index < 0 || index > 6) return false;
    return (daysMask & (1 << index)) != 0;
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'profileId': profileId,
    'kind': kind.name,
    'title': title,
    'minutesFromMidnight': minutesFromMidnight,
    'daysMask': daysMask,
    'enabled': enabled,
    'paused': paused,
    'acknowledgedOn': acknowledgedOn,
    'version': version,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
    'syncState': syncState.name,
    'deleted': deleted,
  };
}

class TargetSet {
  const TargetSet({
    required this.id,
    required this.profileId,
    required this.low,
    required this.high,
    required this.unit,
    required this.effectiveFrom,
    required this.sourceNote,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.context,
    this.effectiveTo,
    this.syncState = SyncState.pending,
    this.deleted = false,
  });

  final String id;
  final String profileId;
  final GlucoseContext? context;
  final double low;
  final double high;
  final GlucoseUnit unit;
  final DateTime effectiveFrom;
  final DateTime? effectiveTo;
  final String sourceNote;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SyncState syncState;
  final bool deleted;

  bool appliesAt(DateTime time) {
    final instant = time.toUtc();
    if (instant.isBefore(effectiveFrom.toUtc())) return false;
    final end = effectiveTo;
    if (end != null && !instant.isBefore(end.toUtc())) return false;
    return true;
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'profileId': profileId,
    'context': context?.name,
    'low': low,
    'high': high,
    'unit': unit.name,
    'effectiveFrom': effectiveFrom.toUtc().toIso8601String(),
    'effectiveTo': effectiveTo?.toUtc().toIso8601String(),
    'sourceNote': sourceNote,
    'version': version,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
    'syncState': syncState.name,
    'deleted': deleted,
  };
}

class MeasurementSlot {
  const MeasurementSlot({
    required this.id,
    required this.profileId,
    required this.label,
    required this.context,
    required this.sortOrder,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.enabled = true,
    this.syncState = SyncState.pending,
    this.deleted = false,
  });

  final String id;
  final String profileId;
  final String label;
  final GlucoseContext context;
  final int sortOrder;
  final bool enabled;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SyncState syncState;
  final bool deleted;

  Map<String, Object?> toJson() => {
    'id': id,
    'profileId': profileId,
    'label': label,
    'context': context.name,
    'sortOrder': sortOrder,
    'enabled': enabled,
    'version': version,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
    'syncState': syncState.name,
    'deleted': deleted,
  };
}

class PregnancyDetails {
  const PregnancyDetails({
    required this.id,
    required this.profileId,
    required this.postMealIntervalMinutes,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.dueDate,
    this.notes,
    this.syncState = SyncState.pending,
    this.deleted = false,
  });

  final String id;
  final String profileId;
  final DateTime? dueDate;
  final int postMealIntervalMinutes;
  final String? notes;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final SyncState syncState;
  final bool deleted;

  Map<String, Object?> toJson() => {
    'id': id,
    'profileId': profileId,
    'dueDate': dueDate?.toUtc().toIso8601String(),
    'postMealIntervalMinutes': postMealIntervalMinutes,
    'notes': notes,
    'version': version,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
    'syncState': syncState.name,
    'deleted': deleted,
  };
}

class SyncConflict {
  const SyncConflict({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.localPayload,
    required this.remotePayload,
    required this.serverVersion,
    required this.createdAt,
    this.resolved = false,
  });

  final String id;
  final String entityType;
  final String entityId;
  final String localPayload;
  final String remotePayload;
  final int serverVersion;
  final DateTime createdAt;
  final bool resolved;
}
