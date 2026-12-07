import 'package:drift/drift.dart';

/// Columns shared by records that can sync. Health rows are soft-deleted.
mixin SyncColumns on Table {
  IntColumn get version => integer().withDefault(const Constant(1))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get syncState => text().withDefault(const Constant('pending'))();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
}

@DataClassName('UserProfileRow')
class UserProfiles extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get displayName => text().nullable()();
  TextColumn get localeCode => text()();
  TextColumn get theme => text()();
  TextColumn get glucoseUnit => text()();
  TextColumn get insulinDoseUnit => text()();
  TextColumn get accountId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('DiabetesProfileRow')
class DiabetesProfiles extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get profileId => text()();
  TextColumn get mode => text()();
  DateTimeColumn get startDate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PregnancyProfileRow')
class PregnancyProfiles extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get profileId => text()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  IntColumn get postMealIntervalMinutes => integer()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MeasurementSlotRow')
class MeasurementSlots extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get profileId => text()();
  TextColumn get label => text()();
  TextColumn get context => text()();
  IntColumn get sortOrder => integer()();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('GlucoseReadingRow')
class GlucoseReadings extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get profileId => text()();
  RealColumn get value => real()();
  TextColumn get unit => text()();
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get context => text()();
  TextColumn get customContext => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get mealId => text().nullable()();
  TextColumn get slotId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('InsulinTypeRow')
class InsulinTypes extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get profileId => text()();
  TextColumn get name => text()();
  TextColumn get category => text().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('InsulinEventRow')
class InsulinEvents extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get profileId => text()();
  TextColumn get insulinTypeId => text()();
  RealColumn get dose => real()();
  TextColumn get unit => text()();
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get site => text().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MealRow')
class Meals extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get profileId => text()();
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get label => text()();
  TextColumn get foods => text().nullable()();
  RealColumn get carbohydrateGrams => real().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('KetoneReadingRow')
class KetoneReadings extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get profileId => text()();
  RealColumn get value => real()();
  TextColumn get unit => text()();
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ReminderRow')
class Reminders extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get profileId => text()();
  TextColumn get kind => text()();
  TextColumn get title => text()();
  IntColumn get minutesFromMidnight => integer()();
  IntColumn get daysMask => integer()();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  BoolColumn get paused => boolean().withDefault(const Constant(false))();
  TextColumn get acknowledgedOn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TargetSetRow')
class TargetSets extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get profileId => text()();
  TextColumn get context => text().nullable()();
  RealColumn get low => real()();
  RealColumn get high => real()();
  TextColumn get unit => text()();
  DateTimeColumn get effectiveFrom => dateTime()();
  DateTimeColumn get effectiveTo => dateTime().nullable()();
  TextColumn get sourceNote => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class OutboxEntries extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()();
  TextColumn get payload => text()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class AuditEvents extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get action => text()();
  TextColumn get detail => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class SyncConflictRows extends Table {
  @override
  String get tableName => 'sync_conflicts';

  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get localPayload => text()();
  TextColumn get remotePayload => text()();
  IntColumn get serverVersion => integer()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get resolved => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
