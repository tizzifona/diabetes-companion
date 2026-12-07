import '../../domain/profile.dart';
import '../../l10n/generated/app_localizations.dart';

String modeLabel(AppLocalizations l10n, DiabetesMode mode) {
  return switch (mode) {
    DiabetesMode.type1 => l10n.modeType1,
    DiabetesMode.type2 => l10n.modeType2,
    DiabetesMode.gestational => l10n.modeGestational,
    DiabetesMode.other => l10n.modeOther,
  };
}

String unitLabel(AppLocalizations l10n, GlucoseUnit unit) {
  return switch (unit) {
    GlucoseUnit.mmolL => l10n.unitMmol,
    GlucoseUnit.mgDl => l10n.unitMgdl,
  };
}

String themeLabel(AppLocalizations l10n, ThemeChoice theme) {
  return switch (theme) {
    ThemeChoice.system => l10n.themeSystem,
    ThemeChoice.light => l10n.themeLight,
    ThemeChoice.dark => l10n.themeDark,
  };
}

String localeLabel(AppLocalizations l10n, String code) {
  return switch (code) {
    'ru' => l10n.languageRussian,
    'es' => l10n.languageSpanish,
    'uk' => l10n.languageUkrainian,
    _ => l10n.languageEnglish,
  };
}
