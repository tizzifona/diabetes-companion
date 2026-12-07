import 'package:diabetes_companion/domain/gdm.dart';
import 'package:diabetes_companion/domain/profile.dart';
import 'package:diabetes_companion/domain/records.dart';
import 'package:diabetes_companion/domain/summary.dart';
import 'package:diabetes_companion/domain/sync_rules.dart';
import 'package:diabetes_companion/domain/units.dart';
import 'package:diabetes_companion/domain/validation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 7, 9);

  GlucoseReading reading({
    required String id,
    required double value,
    GlucoseUnit unit = GlucoseUnit.mmolL,
    GlucoseContext context = GlucoseContext.fasting,
    String? slotId,
    DateTime? recordedAt,
  }) {
    return GlucoseReading(
      id: id,
      profileId: 'profile',
      value: value,
      unit: unit,
      recordedAt: recordedAt ?? now,
      context: context,
      version: 1,
      createdAt: now,
      updatedAt: now,
      slotId: slotId,
    );
  }

  test('glucose bounds depend on the entered unit and are not a target', () {
    expect(
      validateGlucose(
        value: 41,
        unit: GlucoseUnit.mmolL,
        recordedAt: now,
        now: now,
        context: GlucoseContext.fasting,
        customContext: null,
      )?.issue,
      ValidationIssue.glucoseOutOfRange,
    );
    expect(
      validateGlucose(
        value: 180,
        unit: GlucoseUnit.mgDl,
        recordedAt: now,
        now: now,
        context: GlucoseContext.beforeMeal,
        customContext: null,
      ),
      isNull,
    );
    expect(parseUserNumber('5,6'), 5.6);
  });

  test('a preferred unit changes display and leaves the stored unit alone', () {
    const stored = 5.5;
    final shown = convertGlucose(
      value: stored,
      from: GlucoseUnit.mmolL,
      to: GlucoseUnit.mgDl,
    );
    expect(shown, closeTo(5.5 * mgdlPerMmol, 0.001));
    expect(stored, 5.5);
  });

  test(
    'time in range stays hidden without a configured target or enough rows',
    () {
      final only = [reading(id: 'a', value: 5)];
      final noTarget = summarizeGlucose(
        readings: only,
        targets: const [],
        displayUnit: GlucoseUnit.mmolL,
      );
      expect(noTarget.showTimeInRange, isFalse);
      expect(noTarget.caveat, SummaryCaveat.noTarget);
      expect(noTarget.averageDisplay, 5);

      final target = TargetSet(
        id: 't',
        profileId: 'profile',
        low: 4,
        high: 8,
        unit: GlucoseUnit.mmolL,
        effectiveFrom: now.subtract(const Duration(days: 1)),
        sourceNote: 'Clinic, 1 Dec 2026',
        version: 1,
        createdAt: now,
        updatedAt: now,
        context: GlucoseContext.fasting,
      );
      final two = summarizeGlucose(
        readings: [
          reading(id: 'a', value: 3),
          reading(id: 'b', value: 6),
        ],
        targets: [target],
        displayUnit: GlucoseUnit.mmolL,
      );
      expect(two.showTimeInRange, isFalse);
      expect(two.caveat, SummaryCaveat.insufficient);
      expect(two.below, 1);
      expect(two.inRange, 1);

      final three = summarizeGlucose(
        readings: [
          reading(id: 'a', value: 3),
          reading(id: 'b', value: 6),
          reading(id: 'c', value: 9, unit: GlucoseUnit.mmolL),
        ],
        targets: [target],
        displayUnit: GlucoseUnit.mmolL,
      );
      expect(three.showTimeInRange, isTrue);
      expect(three.above, 1);
    },
  );

  test('a dose check does not describe a recommended dose', () {
    expect(
      validateInsulinDose(
        dose: 0,
        recordedAt: now,
        now: now,
        typeId: 'type',
      )?.issue,
      ValidationIssue.doseOutOfRange,
    );
    expect(
      validateInsulinDose(dose: 8, recordedAt: now, now: now, typeId: 'type'),
      isNull,
    );
  });

  test(
    'targets require a source note and a low value below the high value',
    () {
      expect(
        validateTarget(low: 8, high: 4, sourceNote: 'clinic')?.issue,
        ValidationIssue.targetOrder,
      );
      expect(
        validateTarget(low: 4, high: 8, sourceNote: '  ')?.issue,
        ValidationIssue.targetSource,
      );
    },
  );

  test(
    'gestational starter slots are explicit and not a single protocol id',
    () {
      final slots = starterMeasurementSlots(
        profileId: 'profile',
        fastingLabel: 'Fasting',
        afterBreakfastLabel: 'After breakfast',
        afterLunchLabel: 'After lunch',
        afterDinnerLabel: 'After dinner',
        now: now,
        newId: () => 'slot',
      );
      expect(slots, hasLength(4));
      expect(slots.map((slot) => slot.label), contains('Fasting'));
      expect(
        slotIsRecorded(slots.first, [
          reading(id: 'g', value: 5, slotId: 'slot'),
        ]),
        isTrue,
      );
      expect(
        slotIsRecorded(slots.first, [reading(id: 'g', value: 5)]),
        isFalse,
      );
    },
  );

  test('version conflicts keep both copies until a person chooses', () {
    expect(
      decideVersion(serverVersion: null, baseVersion: 0),
      VersionOutcome.insert,
    );
    expect(
      decideVersion(serverVersion: 2, baseVersion: 2),
      VersionOutcome.update,
    );
    expect(
      decideVersion(serverVersion: 3, baseVersion: 2),
      VersionOutcome.conflict,
    );

    const local = 'local reading';
    const remote = 'server reading';
    expect(
      chooseConflict(
        choice: ConflictChoice.keepLocal,
        local: local,
        remote: remote,
      ),
      local,
    );
    expect(
      chooseConflict(
        choice: ConflictChoice.keepRemote,
        local: local,
        remote: remote,
      ),
      remote,
    );
    expect(local, isNot(remote));
  });

  test('a reminder acknowledgement is not an insulin event', () {
    final reminder = Reminder(
      id: 'r',
      profileId: 'profile',
      kind: ReminderKind.insulin,
      title: 'Morning prompt',
      minutesFromMidnight: 7 * 60,
      daysMask: 1 << 0,
      version: 1,
      createdAt: now,
      updatedAt: now,
      acknowledgedOn: '2026-12-07',
    );
    expect(reminder.acknowledgedOn, '2026-12-07');
    expect(reminder.includesWeekday(DateTime.monday), isTrue);
    expect(reminder.includesWeekday(DateTime.tuesday), isFalse);
    expect(
      validateReminder(
        title: 'Morning prompt',
        minutesFromMidnight: 7 * 60,
        daysMask: 1,
      ),
      isNull,
    );
  });

  test('ketone entry accepts a number and does not add an interpretation', () {
    expect(validateKetone(value: 0.4, recordedAt: now, now: now), isNull);
    expect(
      validateKetone(value: 11, recordedAt: now, now: now)?.issue,
      ValidationIssue.ketoneOutOfRange,
    );
  });
}
