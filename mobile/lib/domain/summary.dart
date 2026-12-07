import 'profile.dart';
import 'records.dart';
import 'units.dart';

enum SummaryCaveat { described, noTarget, insufficient }

class GlucoseSummary {
  const GlucoseSummary({
    required this.count,
    required this.averageDisplay,
    required this.displayUnit,
    required this.below,
    required this.inRange,
    required this.above,
    required this.compared,
    required this.showTimeInRange,
    required this.caveat,
  });

  final int count;
  final double? averageDisplay;
  final GlucoseUnit displayUnit;
  final int below;
  final int inRange;
  final int above;
  final int compared;
  final bool showTimeInRange;
  final SummaryCaveat caveat;
}

/// Describes recorded values. It does not decide that a reading is safe.
GlucoseSummary summarizeGlucose({
  required List<GlucoseReading> readings,
  required List<TargetSet> targets,
  required GlucoseUnit displayUnit,
}) {
  final visible = readings.where((reading) => !reading.deleted).toList();
  if (visible.isEmpty) {
    return GlucoseSummary(
      count: 0,
      averageDisplay: null,
      displayUnit: displayUnit,
      below: 0,
      inRange: 0,
      above: 0,
      compared: 0,
      showTimeInRange: false,
      caveat: SummaryCaveat.noTarget,
    );
  }

  var total = 0.0;
  var below = 0;
  var inRange = 0;
  var above = 0;
  var compared = 0;
  for (final reading in visible) {
    total += convertGlucose(
      value: reading.value,
      from: reading.unit,
      to: displayUnit,
    );
    final target = _matchingTarget(reading, targets);
    if (target == null) continue;
    compared += 1;
    final valueInTargetUnit = convertGlucose(
      value: reading.value,
      from: reading.unit,
      to: target.unit,
    );
    if (valueInTargetUnit < target.low) {
      below += 1;
    } else if (valueInTargetUnit > target.high) {
      above += 1;
    } else {
      inRange += 1;
    }
  }

  final show = compared >= 3;
  return GlucoseSummary(
    count: visible.length,
    averageDisplay: total / visible.length,
    displayUnit: displayUnit,
    below: below,
    inRange: inRange,
    above: above,
    compared: compared,
    showTimeInRange: show,
    caveat: compared == 0
        ? SummaryCaveat.noTarget
        : show
        ? SummaryCaveat.described
        : SummaryCaveat.insufficient,
  );
}

TargetSet? _matchingTarget(GlucoseReading reading, List<TargetSet> targets) {
  TargetSet? general;
  for (final target in targets) {
    if (target.deleted || !target.appliesAt(reading.recordedAt)) continue;
    if (target.context == reading.context) return target;
    if (target.context == null) general = target;
  }
  return general;
}

bool slotIsRecorded(
  MeasurementSlot slot,
  List<GlucoseReading> readingsOnThatDay,
) {
  return readingsOnThatDay.any(
    (reading) => !reading.deleted && reading.slotId == slot.id,
  );
}
