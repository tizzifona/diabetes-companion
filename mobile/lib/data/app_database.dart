import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    UserProfiles,
    DiabetesProfiles,
    PregnancyProfiles,
    MeasurementSlots,
    GlucoseReadings,
    InsulinTypes,
    InsulinEvents,
    Meals,
    KetoneReadings,
    Reminders,
    TargetSets,
    OutboxEntries,
    AuditEvents,
    SyncConflictRows,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// Statement logging stays off so glucose values and doses are not written
  /// to the console.
  AppDatabase.file(File file)
    : super(NativeDatabase.createInBackground(file, logStatements: false));

  factory AppDatabase.memory() {
    return AppDatabase(NativeDatabase.memory(logStatements: false));
  }

  static Future<AppDatabase> open() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'diabetes_companion.sqlite'));
    return AppDatabase.file(file);
  }

  @override
  int get schemaVersion => 1;
}
