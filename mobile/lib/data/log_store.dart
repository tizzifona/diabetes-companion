import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../domain/profile.dart';
import '../domain/records.dart';
import '../domain/validation.dart';
import 'app_database.dart';

/// Local log. Every successful write is committed before anything is queued
/// for sync. Invalid input is rejected and does not change the database.
class LogStore {
  LogStore(this._db, {DateTime Function()? clock, Uuid? uuid})
    : _clock = clock ?? DateTime.now,
      _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final DateTime Function() _clock;
  final Uuid _uuid;

  Future<List<GlucoseReading>> listGlucose({
    required String profileId,
    DateTime? from,
    DateTime? to,
    GlucoseContext? context,
  }) async {
    final query = _db.select(_db.glucoseReadings)
      ..where(
        (row) => row.profileId.equals(profileId) & row.deleted.equals(false),
      );
    if (from != null) {
      query.where((row) => row.recordedAt.isBiggerOrEqualValue(from));
    }
    if (to != null) {
      query.where((row) => row.recordedAt.isSmallerOrEqualValue(to));
    }
    if (context != null) {
      query.where((row) => row.context.equals(context.name));
    }
    query.orderBy([(row) => OrderingTerm.desc(row.recordedAt)]);
    final rows = await query.get();
    return rows.map(_glucoseFromRow).toList();
  }

  Future<void> saveGlucose(GlucoseReading reading) async {
    final failure = validateGlucose(
      value: reading.value,
      unit: reading.unit,
      recordedAt: reading.recordedAt,
      now: _clock(),
      context: reading.context,
      customContext: reading.customContext,
    );
    if (failure != null) throw ValidationException(failure);
    final existing = await (_db.select(
      _db.glucoseReadings,
    )..where((row) => row.id.equals(reading.id))).getSingleOrNull();
    final stamped = _stamp(
      version: existing?.version,
      createdAt: existing?.createdAt,
      previousSync: existing?.syncState,
    );
    final stored = GlucoseReading(
      id: reading.id,
      profileId: reading.profileId,
      value: reading.value,
      unit: reading.unit,
      recordedAt: reading.recordedAt,
      context: reading.context,
      customContext: _blankToNull(reading.customContext),
      notes: _blankToNull(reading.notes),
      mealId: reading.mealId,
      slotId: reading.slotId,
      version: stamped.version,
      createdAt: stamped.createdAt,
      updatedAt: stamped.updatedAt,
      syncState: SyncState.pending,
    );
    await _db.transaction(() async {
      await _db
          .into(_db.glucoseReadings)
          .insertOnConflictUpdate(
            GlucoseReadingsCompanion.insert(
              id: stored.id,
              profileId: stored.profileId,
              value: stored.value,
              unit: stored.unit.name,
              recordedAt: stored.recordedAt,
              context: stored.context.name,
              customContext: Value(stored.customContext),
              notes: Value(stored.notes),
              mealId: Value(stored.mealId),
              slotId: Value(stored.slotId),
              version: Value(stored.version),
              createdAt: stored.createdAt,
              updatedAt: stored.updatedAt,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
      await _queue(
        entityType: 'glucose',
        entityId: stored.id,
        operation: 'upsert',
        payload: stored.toJson(),
        now: stamped.updatedAt,
        baseVersion: stamped.baseVersion,
      );
    });
  }

  Future<void> deleteGlucose(String id) => _softDelete(
    table: _db.glucoseReadings,
    id: id,
    entityType: 'glucose',
    mark: (row) => _db
        .update(_db.glucoseReadings)
        .replace(
          row.copyWith(
            deleted: true,
            syncState: 'pending',
            version: row.version + 1,
            updatedAt: _clock().toUtc(),
          ),
        ),
    read: () => (_db.select(
      _db.glucoseReadings,
    )..where((row) => row.id.equals(id))).getSingleOrNull(),
    payloadOf: (row) => _glucoseFromRow(row).toJson(),
  );

  Future<List<InsulinType>> listInsulinTypes(String profileId) async {
    final rows =
        await (_db.select(_db.insulinTypes)
              ..where(
                (row) =>
                    row.profileId.equals(profileId) & row.deleted.equals(false),
              )
              ..orderBy([(row) => OrderingTerm.asc(row.name)]))
            .get();
    return rows.map(_typeFromRow).toList();
  }

  Future<void> saveInsulinType(InsulinType type) async {
    final failure = validateInsulinTypeName(type.name);
    if (failure != null) throw ValidationException(failure);
    final existing = await (_db.select(
      _db.insulinTypes,
    )..where((row) => row.id.equals(type.id))).getSingleOrNull();
    final stamped = _stamp(
      version: existing?.version,
      createdAt: existing?.createdAt,
      previousSync: existing?.syncState,
    );
    final stored = InsulinType(
      id: type.id,
      profileId: type.profileId,
      name: type.name.trim(),
      category: _blankToNull(type.category),
      notes: _blankToNull(type.notes),
      version: stamped.version,
      createdAt: stamped.createdAt,
      updatedAt: stamped.updatedAt,
    );
    await _db.transaction(() async {
      await _db
          .into(_db.insulinTypes)
          .insertOnConflictUpdate(
            InsulinTypesCompanion.insert(
              id: stored.id,
              profileId: stored.profileId,
              name: stored.name,
              category: Value(stored.category),
              notes: Value(stored.notes),
              version: Value(stored.version),
              createdAt: stored.createdAt,
              updatedAt: stored.updatedAt,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
      await _queue(
        entityType: 'insulin_type',
        entityId: stored.id,
        operation: 'upsert',
        payload: stored.toJson(),
        now: stamped.updatedAt,
        baseVersion: stamped.baseVersion,
      );
    });
  }

  Future<List<InsulinEvent>> listInsulinEvents(String profileId) async {
    final rows =
        await (_db.select(_db.insulinEvents)
              ..where(
                (row) =>
                    row.profileId.equals(profileId) & row.deleted.equals(false),
              )
              ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)]))
            .get();
    return rows.map(_eventFromRow).toList();
  }

  Future<void> saveInsulinEvent(InsulinEvent event) async {
    final failure = validateInsulinDose(
      dose: event.dose,
      recordedAt: event.recordedAt,
      now: _clock(),
      typeId: event.insulinTypeId,
    );
    if (failure != null) throw ValidationException(failure);
    final type =
        await (_db.select(_db.insulinTypes)..where(
              (row) =>
                  row.id.equals(event.insulinTypeId) &
                  row.deleted.equals(false),
            ))
            .getSingleOrNull();
    if (type == null) {
      throw const ValidationException(
        ValidationFailure(ValidationIssue.typeName),
      );
    }
    final existing = await (_db.select(
      _db.insulinEvents,
    )..where((row) => row.id.equals(event.id))).getSingleOrNull();
    final stamped = _stamp(
      version: existing?.version,
      createdAt: existing?.createdAt,
      previousSync: existing?.syncState,
    );
    final stored = InsulinEvent(
      id: event.id,
      profileId: event.profileId,
      insulinTypeId: event.insulinTypeId,
      dose: event.dose,
      unit: event.unit.trim().isEmpty ? 'IU' : event.unit.trim(),
      recordedAt: event.recordedAt,
      site: _blankToNull(event.site),
      notes: _blankToNull(event.notes),
      version: stamped.version,
      createdAt: stamped.createdAt,
      updatedAt: stamped.updatedAt,
    );
    await _db.transaction(() async {
      await _db
          .into(_db.insulinEvents)
          .insertOnConflictUpdate(
            InsulinEventsCompanion.insert(
              id: stored.id,
              profileId: stored.profileId,
              insulinTypeId: stored.insulinTypeId,
              dose: stored.dose,
              unit: stored.unit,
              recordedAt: stored.recordedAt,
              site: Value(stored.site),
              notes: Value(stored.notes),
              version: Value(stored.version),
              createdAt: stored.createdAt,
              updatedAt: stored.updatedAt,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
      await _queue(
        entityType: 'insulin_event',
        entityId: stored.id,
        operation: 'upsert',
        payload: stored.toJson(),
        now: stamped.updatedAt,
        baseVersion: stamped.baseVersion,
      );
    });
  }

  Future<List<Meal>> listMeals(String profileId) async {
    final rows =
        await (_db.select(_db.meals)
              ..where(
                (row) =>
                    row.profileId.equals(profileId) & row.deleted.equals(false),
              )
              ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)]))
            .get();
    return rows.map(_mealFromRow).toList();
  }

  Future<void> saveMeal(Meal meal) async {
    final failure = validateMeal(
      label: meal.label,
      carbohydrateGrams: meal.carbohydrateGrams,
      carbsProvided: meal.carbohydrateGrams != null,
      recordedAt: meal.recordedAt,
      now: _clock(),
    );
    if (failure != null) throw ValidationException(failure);
    final existing = await (_db.select(
      _db.meals,
    )..where((row) => row.id.equals(meal.id))).getSingleOrNull();
    final stamped = _stamp(
      version: existing?.version,
      createdAt: existing?.createdAt,
      previousSync: existing?.syncState,
    );
    final stored = Meal(
      id: meal.id,
      profileId: meal.profileId,
      recordedAt: meal.recordedAt,
      label: meal.label.trim(),
      foods: _blankToNull(meal.foods),
      carbohydrateGrams: meal.carbohydrateGrams,
      notes: _blankToNull(meal.notes),
      version: stamped.version,
      createdAt: stamped.createdAt,
      updatedAt: stamped.updatedAt,
    );
    await _db.transaction(() async {
      await _db
          .into(_db.meals)
          .insertOnConflictUpdate(
            MealsCompanion.insert(
              id: stored.id,
              profileId: stored.profileId,
              recordedAt: stored.recordedAt,
              label: stored.label,
              foods: Value(stored.foods),
              carbohydrateGrams: Value(stored.carbohydrateGrams),
              notes: Value(stored.notes),
              version: Value(stored.version),
              createdAt: stored.createdAt,
              updatedAt: stored.updatedAt,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
      await _queue(
        entityType: 'meal',
        entityId: stored.id,
        operation: 'upsert',
        payload: stored.toJson(),
        now: stamped.updatedAt,
        baseVersion: stamped.baseVersion,
      );
    });
  }

  Future<List<KetoneReading>> listKetones(String profileId) async {
    final rows =
        await (_db.select(_db.ketoneReadings)
              ..where(
                (row) =>
                    row.profileId.equals(profileId) & row.deleted.equals(false),
              )
              ..orderBy([(row) => OrderingTerm.desc(row.recordedAt)]))
            .get();
    return rows.map(_ketoneFromRow).toList();
  }

  Future<void> saveKetone(KetoneReading reading) async {
    final failure = validateKetone(
      value: reading.value,
      recordedAt: reading.recordedAt,
      now: _clock(),
    );
    if (failure != null) throw ValidationException(failure);
    final existing = await (_db.select(
      _db.ketoneReadings,
    )..where((row) => row.id.equals(reading.id))).getSingleOrNull();
    final stamped = _stamp(
      version: existing?.version,
      createdAt: existing?.createdAt,
      previousSync: existing?.syncState,
    );
    final stored = KetoneReading(
      id: reading.id,
      profileId: reading.profileId,
      value: reading.value,
      recordedAt: reading.recordedAt,
      notes: _blankToNull(reading.notes),
      version: stamped.version,
      createdAt: stamped.createdAt,
      updatedAt: stamped.updatedAt,
    );
    await _db.transaction(() async {
      await _db
          .into(_db.ketoneReadings)
          .insertOnConflictUpdate(
            KetoneReadingsCompanion.insert(
              id: stored.id,
              profileId: stored.profileId,
              value: stored.value,
              unit: stored.unit,
              recordedAt: stored.recordedAt,
              notes: Value(stored.notes),
              version: Value(stored.version),
              createdAt: stored.createdAt,
              updatedAt: stored.updatedAt,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
      await _queue(
        entityType: 'ketone',
        entityId: stored.id,
        operation: 'upsert',
        payload: stored.toJson(),
        now: stamped.updatedAt,
        baseVersion: stamped.baseVersion,
      );
    });
  }

  Future<List<Reminder>> listReminders(String profileId) async {
    final rows =
        await (_db.select(_db.reminders)
              ..where(
                (row) =>
                    row.profileId.equals(profileId) & row.deleted.equals(false),
              )
              ..orderBy([(row) => OrderingTerm.asc(row.minutesFromMidnight)]))
            .get();
    return rows.map(_reminderFromRow).toList();
  }

  Future<void> saveReminder(Reminder reminder) async {
    final failure = validateReminder(
      title: reminder.title,
      minutesFromMidnight: reminder.minutesFromMidnight,
      daysMask: reminder.daysMask,
    );
    if (failure != null) throw ValidationException(failure);
    final existing = await (_db.select(
      _db.reminders,
    )..where((row) => row.id.equals(reminder.id))).getSingleOrNull();
    final stamped = _stamp(
      version: existing?.version,
      createdAt: existing?.createdAt,
      previousSync: existing?.syncState,
    );
    final stored = Reminder(
      id: reminder.id,
      profileId: reminder.profileId,
      kind: reminder.kind,
      title: reminder.title.trim(),
      minutesFromMidnight: reminder.minutesFromMidnight,
      daysMask: reminder.daysMask,
      enabled: reminder.enabled,
      paused: reminder.paused,
      acknowledgedOn: reminder.acknowledgedOn,
      version: stamped.version,
      createdAt: stamped.createdAt,
      updatedAt: stamped.updatedAt,
    );
    await _writeReminder(stored, stamped.baseVersion);
  }

  Future<void> acknowledgeReminder(String id, String localDate) async {
    final existing = await (_db.select(
      _db.reminders,
    )..where((row) => row.id.equals(id))).getSingleOrNull();
    if (existing == null || existing.deleted) return;
    final current = _reminderFromRow(existing);
    final stamped = _stamp(
      version: existing.version,
      createdAt: existing.createdAt,
      previousSync: existing.syncState,
    );
    await _writeReminder(
      Reminder(
        id: current.id,
        profileId: current.profileId,
        kind: current.kind,
        title: current.title,
        minutesFromMidnight: current.minutesFromMidnight,
        daysMask: current.daysMask,
        enabled: current.enabled,
        paused: current.paused,
        acknowledgedOn: localDate,
        version: stamped.version,
        createdAt: stamped.createdAt,
        updatedAt: stamped.updatedAt,
      ),
      stamped.baseVersion,
    );
  }

  Future<List<TargetSet>> listTargets(String profileId) async {
    final rows =
        await (_db.select(_db.targetSets)..where(
              (row) =>
                  row.profileId.equals(profileId) & row.deleted.equals(false),
            ))
            .get();
    return rows.map(_targetFromRow).toList();
  }

  Future<void> saveTarget(TargetSet target) async {
    final failure = validateTarget(
      low: target.low,
      high: target.high,
      sourceNote: target.sourceNote,
    );
    if (failure != null) throw ValidationException(failure);
    final existing = await (_db.select(
      _db.targetSets,
    )..where((row) => row.id.equals(target.id))).getSingleOrNull();
    final stamped = _stamp(
      version: existing?.version,
      createdAt: existing?.createdAt,
      previousSync: existing?.syncState,
    );
    final stored = TargetSet(
      id: target.id,
      profileId: target.profileId,
      context: target.context,
      low: target.low,
      high: target.high,
      unit: target.unit,
      effectiveFrom: target.effectiveFrom,
      effectiveTo: target.effectiveTo,
      sourceNote: target.sourceNote.trim(),
      version: stamped.version,
      createdAt: stamped.createdAt,
      updatedAt: stamped.updatedAt,
    );
    await _db.transaction(() async {
      await _db
          .into(_db.targetSets)
          .insertOnConflictUpdate(
            TargetSetsCompanion.insert(
              id: stored.id,
              profileId: stored.profileId,
              context: Value(stored.context?.name),
              low: stored.low,
              high: stored.high,
              unit: stored.unit.name,
              effectiveFrom: stored.effectiveFrom,
              effectiveTo: Value(stored.effectiveTo),
              sourceNote: stored.sourceNote,
              version: Value(stored.version),
              createdAt: stored.createdAt,
              updatedAt: stored.updatedAt,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
      await _queue(
        entityType: 'target',
        entityId: stored.id,
        operation: 'upsert',
        payload: stored.toJson(),
        now: stamped.updatedAt,
        baseVersion: stamped.baseVersion,
      );
    });
  }

  Future<List<MeasurementSlot>> listSlots(String profileId) async {
    final rows =
        await (_db.select(_db.measurementSlots)
              ..where(
                (row) =>
                    row.profileId.equals(profileId) & row.deleted.equals(false),
              )
              ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]))
            .get();
    return rows.map(_slotFromRow).toList();
  }

  Future<void> saveSlot(MeasurementSlot slot) async {
    final failure = validateSlotLabel(slot.label);
    if (failure != null) throw ValidationException(failure);
    final existing = await (_db.select(
      _db.measurementSlots,
    )..where((row) => row.id.equals(slot.id))).getSingleOrNull();
    final stamped = _stamp(
      version: existing?.version,
      createdAt: existing?.createdAt,
      previousSync: existing?.syncState,
    );
    final stored = MeasurementSlot(
      id: slot.id,
      profileId: slot.profileId,
      label: slot.label.trim(),
      context: slot.context,
      sortOrder: slot.sortOrder,
      enabled: slot.enabled,
      version: stamped.version,
      createdAt: stamped.createdAt,
      updatedAt: stamped.updatedAt,
    );
    await _db.transaction(() async {
      await _db
          .into(_db.measurementSlots)
          .insertOnConflictUpdate(
            MeasurementSlotsCompanion.insert(
              id: stored.id,
              profileId: stored.profileId,
              label: stored.label,
              context: stored.context.name,
              sortOrder: stored.sortOrder,
              enabled: Value(stored.enabled),
              version: Value(stored.version),
              createdAt: stored.createdAt,
              updatedAt: stored.updatedAt,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
      await _queue(
        entityType: 'slot',
        entityId: stored.id,
        operation: 'upsert',
        payload: stored.toJson(),
        now: stamped.updatedAt,
        baseVersion: stamped.baseVersion,
      );
    });
  }

  Future<PregnancyDetails?> pregnancyFor(String profileId) async {
    final row =
        await (_db.select(_db.pregnancyProfiles)..where(
              (row) =>
                  row.profileId.equals(profileId) & row.deleted.equals(false),
            ))
            .getSingleOrNull();
    if (row == null) return null;
    return PregnancyDetails(
      id: row.id,
      profileId: row.profileId,
      dueDate: row.dueDate,
      postMealIntervalMinutes: row.postMealIntervalMinutes,
      notes: row.notes,
      version: row.version,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      syncState: SyncState.parse(row.syncState),
      deleted: row.deleted,
    );
  }

  Future<void> savePregnancy(PregnancyDetails details) async {
    final failure = validatePostMealInterval(details.postMealIntervalMinutes);
    if (failure != null) throw ValidationException(failure);
    final existing = await (_db.select(
      _db.pregnancyProfiles,
    )..where((row) => row.id.equals(details.id))).getSingleOrNull();
    final stamped = _stamp(
      version: existing?.version,
      createdAt: existing?.createdAt,
      previousSync: existing?.syncState,
    );
    final stored = PregnancyDetails(
      id: details.id,
      profileId: details.profileId,
      dueDate: details.dueDate,
      postMealIntervalMinutes: details.postMealIntervalMinutes,
      notes: _blankToNull(details.notes),
      version: stamped.version,
      createdAt: stamped.createdAt,
      updatedAt: stamped.updatedAt,
    );
    await _db.transaction(() async {
      await _db
          .into(_db.pregnancyProfiles)
          .insertOnConflictUpdate(
            PregnancyProfilesCompanion.insert(
              id: stored.id,
              profileId: stored.profileId,
              dueDate: Value(stored.dueDate),
              postMealIntervalMinutes: stored.postMealIntervalMinutes,
              notes: Value(stored.notes),
              version: Value(stored.version),
              createdAt: stored.createdAt,
              updatedAt: stored.updatedAt,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
      await _queue(
        entityType: 'pregnancy',
        entityId: stored.id,
        operation: 'upsert',
        payload: stored.toJson(),
        now: stamped.updatedAt,
        baseVersion: stamped.baseVersion,
      );
    });
  }

  Future<int> pendingOutboxCount() async {
    final rows = await (_db.select(
      _db.outboxEntries,
    )..where((row) => row.status.equals('pending'))).get();
    return rows.length;
  }

  Future<int> insulinEventCount() async {
    final rows = await _db.select(_db.insulinEvents).get();
    return rows.length;
  }

  Future<void> _writeReminder(Reminder stored, int baseVersion) async {
    await _db.transaction(() async {
      await _db
          .into(_db.reminders)
          .insertOnConflictUpdate(
            RemindersCompanion.insert(
              id: stored.id,
              profileId: stored.profileId,
              kind: stored.kind.name,
              title: stored.title,
              minutesFromMidnight: stored.minutesFromMidnight,
              daysMask: stored.daysMask,
              enabled: Value(stored.enabled),
              paused: Value(stored.paused),
              acknowledgedOn: Value(stored.acknowledgedOn),
              version: Value(stored.version),
              createdAt: stored.createdAt,
              updatedAt: stored.updatedAt,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
      await _queue(
        entityType: 'reminder',
        entityId: stored.id,
        operation: 'upsert',
        payload: stored.toJson(),
        now: stored.updatedAt,
        baseVersion: baseVersion,
      );
    });
  }

  Future<void> _softDelete({
    required TableInfo table,
    required String id,
    required String entityType,
    required Future<void> Function(dynamic row) mark,
    required Future<dynamic> Function() read,
    required Map<String, Object?> Function(dynamic row) payloadOf,
  }) async {
    final row = await read();
    if (row == null || row.deleted == true) return;
    final now = _clock().toUtc();
    await _db.transaction(() async {
      await mark(row);
      await _queue(
        entityType: entityType,
        entityId: id,
        operation: 'delete',
        payload: payloadOf(row),
        now: now,
        baseVersion: row.syncState == 'synced' ? row.version as int : 0,
      );
    });
  }

  _Stamp _stamp({int? version, DateTime? createdAt, String? previousSync}) {
    final now = _clock().toUtc();
    if (version == null) {
      return _Stamp(version: 1, createdAt: now, updatedAt: now, baseVersion: 0);
    }
    final base = previousSync == SyncState.synced.name ? version : 0;
    return _Stamp(
      version: version + 1,
      createdAt: createdAt ?? now,
      updatedAt: now,
      baseVersion: base,
    );
  }

  Future<void> _queue({
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, Object?> payload,
    required DateTime now,
    required int baseVersion,
  }) async {
    final body = jsonEncode({'baseVersion': baseVersion, 'record': payload});
    final pending =
        await (_db.select(_db.outboxEntries)..where(
              (row) =>
                  row.entityId.equals(entityId) & row.status.equals('pending'),
            ))
            .getSingleOrNull();
    if (pending == null) {
      await _db
          .into(_db.outboxEntries)
          .insert(
            OutboxEntriesCompanion.insert(
              id: _uuid.v4(),
              entityType: entityType,
              entityId: entityId,
              operation: operation,
              payload: body,
              createdAt: now,
            ),
          );
    } else {
      await _db
          .into(_db.outboxEntries)
          .insertOnConflictUpdate(
            OutboxEntriesCompanion(
              id: Value(pending.id),
              entityType: Value(entityType),
              entityId: Value(entityId),
              operation: Value(operation),
              payload: Value(body),
              attempts: Value(pending.attempts),
              status: const Value('pending'),
              lastError: const Value(null),
              createdAt: Value(pending.createdAt),
            ),
          );
    }
    await _db
        .into(_db.auditEvents)
        .insert(
          AuditEventsCompanion.insert(
            id: _uuid.v4(),
            entityType: entityType,
            entityId: entityId,
            action: operation,
            detail: operation,
            createdAt: now,
          ),
        );
  }
}

class _Stamp {
  const _Stamp({
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    required this.baseVersion,
  });

  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int baseVersion;
}

String? _blankToNull(String? value) {
  final trimmed = value?.trim();
  if (trimmed == null || trimmed.isEmpty) return null;
  return trimmed;
}

GlucoseReading _glucoseFromRow(GlucoseReadingRow row) {
  return GlucoseReading(
    id: row.id,
    profileId: row.profileId,
    value: row.value,
    unit: GlucoseUnit.parse(row.unit),
    recordedAt: row.recordedAt,
    context: GlucoseContext.parse(row.context),
    customContext: row.customContext,
    notes: row.notes,
    mealId: row.mealId,
    slotId: row.slotId,
    version: row.version,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    syncState: SyncState.parse(row.syncState),
    deleted: row.deleted,
  );
}

InsulinType _typeFromRow(InsulinTypeRow row) {
  return InsulinType(
    id: row.id,
    profileId: row.profileId,
    name: row.name,
    category: row.category,
    notes: row.notes,
    version: row.version,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    syncState: SyncState.parse(row.syncState),
    deleted: row.deleted,
  );
}

InsulinEvent _eventFromRow(InsulinEventRow row) {
  return InsulinEvent(
    id: row.id,
    profileId: row.profileId,
    insulinTypeId: row.insulinTypeId,
    dose: row.dose,
    unit: row.unit,
    recordedAt: row.recordedAt,
    site: row.site,
    notes: row.notes,
    version: row.version,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    syncState: SyncState.parse(row.syncState),
    deleted: row.deleted,
  );
}

Meal _mealFromRow(MealRow row) {
  return Meal(
    id: row.id,
    profileId: row.profileId,
    recordedAt: row.recordedAt,
    label: row.label,
    foods: row.foods,
    carbohydrateGrams: row.carbohydrateGrams,
    notes: row.notes,
    version: row.version,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    syncState: SyncState.parse(row.syncState),
    deleted: row.deleted,
  );
}

KetoneReading _ketoneFromRow(KetoneReadingRow row) {
  return KetoneReading(
    id: row.id,
    profileId: row.profileId,
    value: row.value,
    unit: row.unit,
    recordedAt: row.recordedAt,
    notes: row.notes,
    version: row.version,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    syncState: SyncState.parse(row.syncState),
    deleted: row.deleted,
  );
}

Reminder _reminderFromRow(ReminderRow row) {
  return Reminder(
    id: row.id,
    profileId: row.profileId,
    kind: ReminderKind.parse(row.kind),
    title: row.title,
    minutesFromMidnight: row.minutesFromMidnight,
    daysMask: row.daysMask,
    enabled: row.enabled,
    paused: row.paused,
    acknowledgedOn: row.acknowledgedOn,
    version: row.version,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    syncState: SyncState.parse(row.syncState),
    deleted: row.deleted,
  );
}

TargetSet _targetFromRow(TargetSetRow row) {
  return TargetSet(
    id: row.id,
    profileId: row.profileId,
    context: row.context == null ? null : GlucoseContext.parse(row.context!),
    low: row.low,
    high: row.high,
    unit: GlucoseUnit.parse(row.unit),
    effectiveFrom: row.effectiveFrom,
    effectiveTo: row.effectiveTo,
    sourceNote: row.sourceNote,
    version: row.version,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    syncState: SyncState.parse(row.syncState),
    deleted: row.deleted,
  );
}

MeasurementSlot _slotFromRow(MeasurementSlotRow row) {
  return MeasurementSlot(
    id: row.id,
    profileId: row.profileId,
    label: row.label,
    context: GlucoseContext.parse(row.context),
    sortOrder: row.sortOrder,
    enabled: row.enabled,
    version: row.version,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    syncState: SyncState.parse(row.syncState),
    deleted: row.deleted,
  );
}
