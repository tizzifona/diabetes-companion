/// Local profile created during setup. An account id is optional and empty
/// until the person chooses sync.
enum DiabetesMode {
  type1,
  type2,
  gestational,
  other;

  static DiabetesMode parse(String raw) {
    return DiabetesMode.values.firstWhere(
      (mode) => mode.name == raw,
      orElse: () => DiabetesMode.other,
    );
  }
}

enum GlucoseUnit {
  mmolL,
  mgDl;

  String get code => switch (this) {
    GlucoseUnit.mmolL => 'mmol_l',
    GlucoseUnit.mgDl => 'mg_dl',
  };

  static GlucoseUnit parse(String raw) {
    return GlucoseUnit.values.firstWhere(
      (unit) => unit.name == raw || unit.code == raw,
      orElse: () => GlucoseUnit.mmolL,
    );
  }
}

enum ThemeChoice {
  system,
  light,
  dark;

  static ThemeChoice parse(String raw) {
    return ThemeChoice.values.firstWhere(
      (choice) => choice.name == raw,
      orElse: () => ThemeChoice.system,
    );
  }
}

const supportedLocaleCodes = ['en', 'ru', 'es', 'uk'];

class LocalProfile {
  const LocalProfile({
    required this.id,
    required this.mode,
    required this.glucoseUnit,
    required this.localeCode,
    required this.theme,
    this.displayName,
    this.insulinDoseUnit = 'IU',
    this.accountId,
  });

  final String id;
  final String? displayName;
  final DiabetesMode mode;
  final GlucoseUnit glucoseUnit;
  final String localeCode;
  final ThemeChoice theme;
  final String insulinDoseUnit;
  final String? accountId;

  bool get isGestational => mode == DiabetesMode.gestational;

  LocalProfile copyWith({
    String? id,
    String? displayName,
    bool clearDisplayName = false,
    DiabetesMode? mode,
    GlucoseUnit? glucoseUnit,
    String? localeCode,
    ThemeChoice? theme,
    String? insulinDoseUnit,
    String? accountId,
    bool clearAccountId = false,
  }) {
    return LocalProfile(
      id: id ?? this.id,
      displayName: clearDisplayName ? null : (displayName ?? this.displayName),
      mode: mode ?? this.mode,
      glucoseUnit: glucoseUnit ?? this.glucoseUnit,
      localeCode: localeCode ?? this.localeCode,
      theme: theme ?? this.theme,
      insulinDoseUnit: insulinDoseUnit ?? this.insulinDoseUnit,
      accountId: clearAccountId ? null : (accountId ?? this.accountId),
    );
  }

  Map<String, Object?> toJson() {
    return {
      'id': id,
      'displayName': displayName,
      'mode': mode.name,
      'glucoseUnit': glucoseUnit.name,
      'localeCode': localeCode,
      'theme': theme.name,
      'insulinDoseUnit': insulinDoseUnit,
      'accountId': accountId,
    };
  }

  factory LocalProfile.fromJson(Map<String, Object?> json) {
    final locale = json['localeCode'] as String? ?? 'en';
    return LocalProfile(
      id: json['id']! as String,
      displayName: json['displayName'] as String?,
      mode: DiabetesMode.parse(json['mode'] as String? ?? 'other'),
      glucoseUnit: GlucoseUnit.parse(json['glucoseUnit'] as String? ?? 'mmolL'),
      localeCode: supportedLocaleCodes.contains(locale) ? locale : 'en',
      theme: ThemeChoice.parse(json['theme'] as String? ?? 'system'),
      insulinDoseUnit:
          (json['insulinDoseUnit'] as String?)?.trim().isNotEmpty == true
          ? (json['insulinDoseUnit'] as String).trim()
          : 'IU',
      accountId: json['accountId'] as String?,
    );
  }
}

/// Phrases that must never appear in product copy. The app describes records.
/// It does not tell a person how to treat them.
const bannedTreatmentPhrases = <String>[
  'increase your dose',
  'decrease your dose',
  'you should inject',
  'start insulin',
  'stop insulin',
  'увеличьте дозу',
  'уменьшите дозу',
  'начните инсулин',
  'aumente la dosis',
  'disminuya la dosis',
  'збільште дозу',
  'зменште дозу',
];
