import 'package:diabetes_companion/features/insights/report_export.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'a csv report names the unit, the dates, and the missing-data caveat',
    () {
      final report = ReportDocument(
        title: 'Diabetes Companion report',
        profileLine: 'Profile: Type 1 diabetes',
        rangeLine: '1 Dec 2026 – 7 Dec 2026',
        generatedLine: 'Generated 2026-12-07T09:00:00Z',
        disclaimer: 'This summary describes recorded values. It is not a diagnosis or a treatment recommendation.',
        missingDataCaveat:
            'Gaps are simply times with no record. They are not estimated.',
        lines: [
          ReportLine(
            when: DateTime.utc(2026, 12, 7, 8),
            kind: 'Glucose',
            value: '5.6',
            unit: 'mmol/L',
            detail: 'Fasting',
          ),
        ],
      );

      final csv = buildCsvReport(report);

      expect(csv, contains('mmol/L'));
      expect(csv, contains('1 Dec 2026'));
      expect(csv, contains('not a diagnosis'));
      expect(csv, contains('not estimated'));
      expect(csv.toLowerCase(), isNot(contains('increase your dose')));
    },
  );
}
