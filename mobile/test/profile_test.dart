import 'dart:io';

import 'package:diabetes_companion/domain/profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('profile json keeps the unit and mode that were saved', () {
    const original = LocalProfile(
      id: 'profile-1',
      displayName: 'Ada',
      mode: DiabetesMode.gestational,
      glucoseUnit: GlucoseUnit.mgDl,
      localeCode: 'uk',
      theme: ThemeChoice.dark,
      insulinDoseUnit: 'IU',
    );

    final restored = LocalProfile.fromJson(original.toJson());

    expect(restored.id, 'profile-1');
    expect(restored.displayName, 'Ada');
    expect(restored.mode, DiabetesMode.gestational);
    expect(restored.glucoseUnit, GlucoseUnit.mgDl);
    expect(restored.localeCode, 'uk');
    expect(restored.theme, ThemeChoice.dark);
    expect(restored.isGestational, isTrue);
  });

  test('an unknown locale falls back to English', () {
    final profile = LocalProfile.fromJson({
      'id': 'profile-2',
      'mode': 'type1',
      'glucoseUnit': 'mmol_l',
      'localeCode': 'fr',
      'theme': 'system',
    });

    expect(profile.localeCode, 'en');
    expect(profile.glucoseUnit, GlucoseUnit.mmolL);
  });

  test('launch copy does not give treatment advice', () {
    final directory = Directory('lib/l10n');
    expect(directory.existsSync(), isTrue);
    final files = directory.listSync().whereType<File>().where(
      (file) => file.path.endsWith('.arb'),
    );
    expect(files, isNotEmpty);
    for (final file in files) {
      final text = file.readAsStringSync().toLowerCase();
      for (final phrase in bannedTreatmentPhrases) {
        expect(
          text.contains(phrase),
          isFalse,
          reason: '${file.path} contains "$phrase"',
        );
      }
    }
  });
}
