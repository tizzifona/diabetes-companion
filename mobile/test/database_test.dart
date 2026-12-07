import 'package:diabetes_companion/data/app_database.dart';
import 'package:diabetes_companion/data/log_store.dart';
import 'package:diabetes_companion/data/profile_repository.dart';
import 'package:diabetes_companion/domain/profile.dart';
import 'package:diabetes_companion/domain/records.dart';
import 'package:diabetes_companion/domain/validation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase database;
  late LogStore store;

  final now = DateTime.utc(2026, 12, 7, 8);

  setUp(() {
    database = AppDatabase.memory();
    store = LogStore(database, clock: () => now);
  });

  tearDown(() => database.close());

  GlucoseReading sample(String id, {double value = 6.2}) {
    return GlucoseReading(
      id: id,
      profileId: 'profile',
      value: value,
      unit: GlucoseUnit.mmolL,
      recordedAt: now,
      context: GlucoseContext.fasting,
      version: 1,
      createdAt: now,
      updatedAt: now,
    );
  }

  test('a reading survives in the local database and a retry does not duplicate it', () async {
    await store.saveGlucose(sample('reading-1'));
    await store.saveGlucose(sample('reading-1', value: 6.4));

    final listed = await store.listGlucose(profileId: 'profile');
    expect(listed, hasLength(1));
    expect(listed.single.value, 6.4);
    expect(listed.single.version, 2);
    expect(listed.single.unit, GlucoseUnit.mmolL);
    expect(await store.pendingOutboxCount(), 1);
  });

  test(
    'an impossible glucose value is rejected and nothing is stored',
    () async {
      expect(
        () => store.saveGlucose(sample('bad', value: 80)),
        throwsA(isA<ValidationException>()),
      );
      expect(await store.listGlucose(profileId: 'profile'), isEmpty);
      expect(await store.pendingOutboxCount(), 0);
    },
  );

  test('seeing a reminder does not create an insulin dose', () async {
    await store.saveReminder(
      Reminder(
        id: 'reminder',
        profileId: 'profile',
        kind: ReminderKind.insulin,
        title: 'Morning prompt',
        minutesFromMidnight: 7 * 60,
        daysMask: 1,
        version: 1,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await store.acknowledgeReminder('reminder', '2026-12-07');

    final reminders = await store.listReminders('profile');
    expect(reminders.single.acknowledgedOn, '2026-12-07');
    expect(await store.insulinEventCount(), 0);
  });

  test(
    'gestational setup does not insert a measurement schedule on its own',
    () async {
      SharedPreferences.setMockInitialValues({});
      final preferences = await SharedPreferences.getInstance();
      final profiles = DriftProfileRepository(database, preferences);
      await profiles.save(
        const LocalProfile(
          id: 'profile',
          mode: DiabetesMode.gestational,
          glucoseUnit: GlucoseUnit.mmolL,
          localeCode: 'en',
          theme: ThemeChoice.system,
        ),
      );

      expect(await store.listSlots('profile'), isEmpty);
      expect(await store.pregnancyFor('profile'), isNull);
      final loaded = await profiles.read();
      expect(loaded?.isGestational, isTrue);

      await profiles.clear();
      expect(await profiles.read(), isNull);
      expect(await store.listGlucose(profileId: 'profile'), isEmpty);
    },
  );
}
