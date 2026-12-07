import '../../domain/validation.dart';
import '../../l10n/generated/app_localizations.dart';

String validationText(AppLocalizations l10n, ValidationFailure failure) {
  return switch (failure.issue) {
    ValidationIssue.required => l10n.requiredField,
    ValidationIssue.notANumber => l10n.enterANumber,
    ValidationIssue.glucoseOutOfRange => l10n.valueOutOfRange(
      failure.min ?? '',
      failure.max ?? '',
      failure.unit ?? '',
    ),
    ValidationIssue.ketoneOutOfRange => l10n.valueOutOfRange(
      '0',
      '10',
      l10n.ketoneUnit,
    ),
    ValidationIssue.doseOutOfRange => l10n.doseOutOfRange,
    ValidationIssue.carbsOutOfRange => l10n.carbsInvalid,
    ValidationIssue.futureTime => l10n.futureTimeError,
    ValidationIssue.customContext => l10n.requiredField,
    ValidationIssue.targetOrder => l10n.targetInvalid,
    ValidationIssue.targetSource => l10n.targetSourceRequired,
    ValidationIssue.reminderTitle ||
    ValidationIssue.mealLabel ||
    ValidationIssue.typeName ||
    ValidationIssue.slotLabel => l10n.requiredField,
    ValidationIssue.reminderDays => l10n.pickAtLeastOneDay,
    ValidationIssue.reminderTime => l10n.requiredField,
    ValidationIssue.intervalRange => l10n.postMealIntervalHelp,
  };
}
