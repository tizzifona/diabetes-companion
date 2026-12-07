import 'records.dart';

/// A starting list the person can copy on purpose. It is not applied during
/// setup and it is not a clinical protocol.
List<MeasurementSlot> starterMeasurementSlots({
  required String profileId,
  required String fastingLabel,
  required String afterBreakfastLabel,
  required String afterLunchLabel,
  required String afterDinnerLabel,
  required DateTime now,
  required String Function() newId,
}) {
  final labels = [
    (fastingLabel, GlucoseContext.fasting),
    (afterBreakfastLabel, GlucoseContext.afterMeal),
    (afterLunchLabel, GlucoseContext.afterMeal),
    (afterDinnerLabel, GlucoseContext.afterMeal),
  ];
  return [
    for (var index = 0; index < labels.length; index++)
      MeasurementSlot(
        id: newId(),
        profileId: profileId,
        label: labels[index].$1,
        context: labels[index].$2,
        sortOrder: index,
        version: 1,
        createdAt: now,
        updatedAt: now,
      ),
  ];
}
