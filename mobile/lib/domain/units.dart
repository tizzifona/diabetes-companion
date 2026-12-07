import 'profile.dart';

/// Display conversion factor. Stored readings keep the unit they were entered with.
const mgdlPerMmol = 18.0182;

double toMmol(double value, GlucoseUnit unit) {
  return switch (unit) {
    GlucoseUnit.mmolL => value,
    GlucoseUnit.mgDl => value / mgdlPerMmol,
  };
}

double convertGlucose({
  required double value,
  required GlucoseUnit from,
  required GlucoseUnit to,
}) {
  if (from == to) return value;
  final mmol = toMmol(value, from);
  return switch (to) {
    GlucoseUnit.mmolL => mmol,
    GlucoseUnit.mgDl => mmol * mgdlPerMmol,
  };
}

String formatGlucose(double value, GlucoseUnit unit) {
  final digits = unit == GlucoseUnit.mmolL ? 1 : 0;
  return value.toStringAsFixed(digits);
}
