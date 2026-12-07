import 'profile.dart';
import 'records.dart';

enum ValidationIssue {
  required,
  notANumber,
  glucoseOutOfRange,
  ketoneOutOfRange,
  doseOutOfRange,
  carbsOutOfRange,
  futureTime,
  customContext,
  targetOrder,
  targetSource,
  reminderTitle,
  reminderDays,
  reminderTime,
  slotLabel,
  mealLabel,
  typeName,
  intervalRange,
}

class ValidationFailure {
  const ValidationFailure(this.issue, {this.min, this.max, this.unit});

  final ValidationIssue issue;
  final String? min;
  final String? max;
  final String? unit;
}

class ValidationException implements Exception {
  const ValidationException(this.failure);

  final ValidationFailure failure;

  @override
  String toString() => 'ValidationException(${failure.issue.name})';
}

const glucoseMmolMin = 0.1;
const glucoseMmolMax = 40.0;
const glucoseMgdlMin = 2.0;
const glucoseMgdlMax = 720.0;
const ketoneMax = 10.0;
const doseMax = 300.0;
const carbsMax = 1000.0;
const futureSkew = Duration(minutes: 5);

double? parseUserNumber(String raw) {
  final trimmed = raw.trim().replaceAll(' ', '').replaceAll(',', '.');
  if (trimmed.isEmpty) return null;
  return double.tryParse(trimmed);
}

bool isTooFarInFuture(DateTime recordedAt, DateTime now) {
  return recordedAt.toUtc().isAfter(now.toUtc().add(futureSkew));
}

ValidationFailure? validateGlucose({
  required double? value,
  required GlucoseUnit unit,
  required DateTime recordedAt,
  required DateTime now,
  required GlucoseContext context,
  required String? customContext,
}) {
  if (value == null) return const ValidationFailure(ValidationIssue.notANumber);
  final min = unit == GlucoseUnit.mmolL ? glucoseMmolMin : glucoseMgdlMin;
  final max = unit == GlucoseUnit.mmolL ? glucoseMmolMax : glucoseMgdlMax;
  if (value < min || value > max) {
    return ValidationFailure(
      ValidationIssue.glucoseOutOfRange,
      min: _trim(min),
      max: _trim(max),
      unit: unit == GlucoseUnit.mmolL ? 'mmol/L' : 'mg/dL',
    );
  }
  if (isTooFarInFuture(recordedAt, now)) {
    return const ValidationFailure(ValidationIssue.futureTime);
  }
  if (context == GlucoseContext.custom &&
      (customContext == null || customContext.trim().isEmpty)) {
    return const ValidationFailure(ValidationIssue.customContext);
  }
  return null;
}

ValidationFailure? validateKetone({
  required double? value,
  required DateTime recordedAt,
  required DateTime now,
}) {
  if (value == null) return const ValidationFailure(ValidationIssue.notANumber);
  if (value < 0 || value > ketoneMax) {
    return const ValidationFailure(ValidationIssue.ketoneOutOfRange);
  }
  if (isTooFarInFuture(recordedAt, now)) {
    return const ValidationFailure(ValidationIssue.futureTime);
  }
  return null;
}

ValidationFailure? validateInsulinDose({
  required double? dose,
  required DateTime recordedAt,
  required DateTime now,
  required String? typeId,
}) {
  if (typeId == null || typeId.isEmpty) {
    return const ValidationFailure(ValidationIssue.typeName);
  }
  if (dose == null) return const ValidationFailure(ValidationIssue.notANumber);
  if (dose <= 0 || dose > doseMax) {
    return const ValidationFailure(ValidationIssue.doseOutOfRange);
  }
  if (isTooFarInFuture(recordedAt, now)) {
    return const ValidationFailure(ValidationIssue.futureTime);
  }
  return null;
}

ValidationFailure? validateInsulinTypeName(String name) {
  if (name.trim().isEmpty) {
    return const ValidationFailure(ValidationIssue.typeName);
  }
  return null;
}

ValidationFailure? validateMeal({
  required String label,
  required double? carbohydrateGrams,
  required bool carbsProvided,
  required DateTime recordedAt,
  required DateTime now,
}) {
  if (label.trim().isEmpty) {
    return const ValidationFailure(ValidationIssue.mealLabel);
  }
  if (carbsProvided &&
      (carbohydrateGrams == null ||
          carbohydrateGrams < 0 ||
          carbohydrateGrams > carbsMax)) {
    return const ValidationFailure(ValidationIssue.carbsOutOfRange);
  }
  if (isTooFarInFuture(recordedAt, now)) {
    return const ValidationFailure(ValidationIssue.futureTime);
  }
  return null;
}

ValidationFailure? validateTarget({
  required double? low,
  required double? high,
  required String sourceNote,
}) {
  if (low == null || high == null) {
    return const ValidationFailure(ValidationIssue.notANumber);
  }
  if (low <= 0 || high <= 0 || low >= high) {
    return const ValidationFailure(ValidationIssue.targetOrder);
  }
  if (sourceNote.trim().isEmpty) {
    return const ValidationFailure(ValidationIssue.targetSource);
  }
  return null;
}

ValidationFailure? validateReminder({
  required String title,
  required int minutesFromMidnight,
  required int daysMask,
}) {
  if (title.trim().isEmpty) {
    return const ValidationFailure(ValidationIssue.reminderTitle);
  }
  if (minutesFromMidnight < 0 || minutesFromMidnight >= 24 * 60) {
    return const ValidationFailure(ValidationIssue.reminderTime);
  }
  if (daysMask <= 0 || daysMask > 127) {
    return const ValidationFailure(ValidationIssue.reminderDays);
  }
  return null;
}

ValidationFailure? validateSlotLabel(String label) {
  if (label.trim().isEmpty) {
    return const ValidationFailure(ValidationIssue.slotLabel);
  }
  return null;
}

ValidationFailure? validatePostMealInterval(int minutes) {
  if (minutes < 0 || minutes > 360) {
    return const ValidationFailure(ValidationIssue.intervalRange);
  }
  return null;
}

String _trim(double value) {
  if (value == value.roundToDouble()) return value.toStringAsFixed(0);
  return value.toString();
}
