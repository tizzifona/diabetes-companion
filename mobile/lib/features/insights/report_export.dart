import 'package:excel/excel.dart';
import 'package:pdf/widgets.dart' as pw;

class ReportLine {
  const ReportLine({
    required this.when,
    required this.kind,
    required this.value,
    required this.unit,
    required this.detail,
  });

  final DateTime when;
  final String kind;
  final String value;
  final String unit;
  final String detail;
}

class ReportDocument {
  const ReportDocument({
    required this.title,
    required this.profileLine,
    required this.rangeLine,
    required this.generatedLine,
    required this.disclaimer,
    required this.missingDataCaveat,
    required this.lines,
  });

  final String title;
  final String profileLine;
  final String rangeLine;
  final String generatedLine;
  final String disclaimer;
  final String missingDataCaveat;
  final List<ReportLine> lines;
}

String buildCsvReport(ReportDocument report) {
  final buffer = StringBuffer()
    ..writeln(report.title)
    ..writeln(report.profileLine)
    ..writeln(report.rangeLine)
    ..writeln(report.generatedLine)
    ..writeln(report.disclaimer)
    ..writeln(report.missingDataCaveat)
    ..writeln('when,kind,value,unit,detail');
  for (final line in report.lines) {
    buffer.writeln(
      [
        line.when.toUtc().toIso8601String(),
        _csv(line.kind),
        _csv(line.value),
        _csv(line.unit),
        _csv(line.detail),
      ].join(','),
    );
  }
  return buffer.toString();
}

List<int> buildXlsxReport(ReportDocument report) {
  final book = Excel.createExcel();
  final sheet = book['Report'];
  sheet.appendRow([
    TextCellValue(report.title),
    TextCellValue(report.profileLine),
  ]);
  sheet.appendRow([TextCellValue(report.rangeLine)]);
  sheet.appendRow([TextCellValue(report.generatedLine)]);
  sheet.appendRow([TextCellValue(report.disclaimer)]);
  sheet.appendRow([TextCellValue(report.missingDataCaveat)]);
  sheet.appendRow([
    TextCellValue('when'),
    TextCellValue('kind'),
    TextCellValue('value'),
    TextCellValue('unit'),
    TextCellValue('detail'),
  ]);
  for (final line in report.lines) {
    sheet.appendRow([
      TextCellValue(line.when.toUtc().toIso8601String()),
      TextCellValue(line.kind),
      TextCellValue(line.value),
      TextCellValue(line.unit),
      TextCellValue(line.detail),
    ]);
  }
  final bytes = book.encode();
  return bytes ?? const [];
}

Future<List<int>> buildPdfReport(ReportDocument report) async {
  final document = pw.Document();
  document.addPage(
    pw.MultiPage(
      build: (context) => [
        pw.Text(
          report.title,
          style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 8),
        pw.Text(report.profileLine),
        pw.Text(report.rangeLine),
        pw.Text(report.generatedLine),
        pw.SizedBox(height: 12),
        pw.Text(report.disclaimer),
        pw.Text(report.missingDataCaveat),
        pw.SizedBox(height: 12),
        pw.TableHelper.fromTextArray(
          headers: const ['when', 'kind', 'value', 'unit', 'detail'],
          data: [
            for (final line in report.lines)
              [
                line.when.toUtc().toIso8601String(),
                line.kind,
                line.value,
                line.unit,
                line.detail,
              ],
          ],
        ),
      ],
    ),
  );
  return document.save();
}

String _csv(String value) {
  final escaped = value.replaceAll('"', '""');
  return '"$escaped"';
}
