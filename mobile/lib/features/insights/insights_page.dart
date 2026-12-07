import 'dart:convert';
import 'dart:io';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/l10n_ext.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../core/providers.dart';
import '../../domain/profile.dart';
import '../../domain/records.dart';
import '../../domain/summary.dart';
import '../../domain/units.dart';
import '../logging/log_revision.dart';
import '../profile/profile_labels.dart';
import 'report_export.dart';

enum InsightRange { day, week, month }

class InsightsPage extends ConsumerStatefulWidget {
  const InsightsPage({super.key});

  @override
  ConsumerState<InsightsPage> createState() => _InsightsPageState();
}

class _InsightsPageState extends ConsumerState<InsightsPage> {
  InsightRange _range = InsightRange.week;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profile = ref.watch(profileControllerProvider).value;
    final readings =
        ref.watch(glucoseListProvider).value ?? const <GlucoseReading>[];
    final targets = ref.watch(targetListProvider).value ?? const <TargetSet>[];
    final meals = ref.watch(mealListProvider).value ?? const <Meal>[];
    final events =
        ref.watch(insulinEventListProvider).value ?? const <InsulinEvent>[];
    final ketones =
        ref.watch(ketoneListProvider).value ?? const <KetoneReading>[];
    final now = DateTime.now();
    final start = switch (_range) {
      InsightRange.day => DateTime(now.year, now.month, now.day),
      InsightRange.week => now.subtract(const Duration(days: 7)),
      InsightRange.month => now.subtract(const Duration(days: 30)),
    };
    final inRange = readings
        .where((reading) => !reading.recordedAt.toLocal().isBefore(start))
        .toList();
    final unit = profile?.glucoseUnit ?? GlucoseUnit.mmolL;
    final summary = summarizeGlucose(
      readings: inRange,
      targets: targets,
      displayUnit: unit,
    );
    final caveat = switch (summary.caveat) {
      SummaryCaveat.noTarget => l10n.noTargetCaveat,
      SummaryCaveat.insufficient => l10n.insufficientForRange,
      SummaryCaveat.described => l10n.insightDisclaimer,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabInsights)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          SegmentedButton<InsightRange>(
            segments: [
              ButtonSegment(
                value: InsightRange.day,
                label: Text(l10n.rangeDay),
              ),
              ButtonSegment(
                value: InsightRange.week,
                label: Text(l10n.rangeWeek),
              ),
              ButtonSegment(
                value: InsightRange.month,
                label: Text(l10n.rangeMonth),
              ),
            ],
            selected: {_range},
            onSelectionChanged: (value) => setState(() => _range = value.first),
          ),
          const SizedBox(height: 16),
          Text(l10n.readingsCount(summary.count)),
          if (summary.averageDisplay != null)
            Text(
              '${l10n.averageLabel}: ${formatGlucose(summary.averageDisplay!, unit)} ${unitLabel(l10n, unit)}',
            ),
          const SizedBox(height: 8),
          Text(l10n.timeInRange),
          Text(
            summary.showTimeInRange
                ? '${summary.inRange} / ${summary.compared} · ${l10n.belowRange} ${summary.below} · ${l10n.aboveRange} ${summary.above}'
                : caveat,
          ),
          const SizedBox(height: 8),
          Text(l10n.insightDisclaimer),
          const SizedBox(height: 16),
          if (inRange.length >= 2)
            SizedBox(
              height: 180,
              child: LineChart(
                LineChartData(
                  titlesData: const FlTitlesData(show: false),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: [
                        for (var index = 0; index < inRange.length; index++)
                          FlSpot(
                            index.toDouble(),
                            convertGlucose(
                              value: inRange[inRange.length - 1 - index].value,
                              from: inRange[inRange.length - 1 - index].unit,
                              to: unit,
                            ),
                          ),
                      ],
                      isCurved: false,
                      dotData: const FlDotData(show: true),
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ],
                ),
              ),
            )
          else
            Text(l10n.insightsEmptyBody),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton(
                onPressed: profile == null
                    ? null
                    : () => _share(
                        context,
                        profile,
                        start,
                        now,
                        inRange,
                        meals,
                        events,
                        ketones,
                        'csv',
                      ),
                child: Text(l10n.exportCsv),
              ),
              OutlinedButton(
                onPressed: profile == null
                    ? null
                    : () => _share(
                        context,
                        profile,
                        start,
                        now,
                        inRange,
                        meals,
                        events,
                        ketones,
                        'xlsx',
                      ),
                child: Text(l10n.exportXlsx),
              ),
              OutlinedButton(
                onPressed: profile == null
                    ? null
                    : () => _share(
                        context,
                        profile,
                        start,
                        now,
                        inRange,
                        meals,
                        events,
                        ketones,
                        'pdf',
                      ),
                child: Text(l10n.exportPdf),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _share(
    BuildContext context,
    LocalProfile profile,
    DateTime start,
    DateTime end,
    List<GlucoseReading> readings,
    List<Meal> meals,
    List<InsulinEvent> events,
    List<KetoneReading> ketones,
    String kind,
  ) async {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();
    final format = DateFormat.yMMMd(locale);
    final report = ReportDocument(
      title: l10n.reportTitle,
      profileLine: '${l10n.profileContext}: ${modeLabel(l10n, profile.mode)}',
      rangeLine: l10n.dateRangeLabel(format.format(start), format.format(end)),
      generatedLine: l10n.generatedOn(DateTime.now().toUtc().toIso8601String()),
      disclaimer: l10n.insightDisclaimer,
      missingDataCaveat: l10n.missingDataCaveat,
      lines: [
        for (final reading in readings)
          ReportLine(
            when: reading.recordedAt,
            kind: l10n.tabGlucose,
            value: formatGlucose(reading.value, reading.unit),
            unit: unitLabel(l10n, reading.unit),
            detail: _contextLabel(l10n, reading.context),
          ),
        for (final event in events)
          ReportLine(
            when: event.recordedAt,
            kind: l10n.recordedDose,
            value: event.dose.toString(),
            unit: event.unit,
            detail: event.site ?? '',
          ),
        for (final meal in meals)
          ReportLine(
            when: meal.recordedAt,
            kind: l10n.mealLabel,
            value: meal.carbohydrateGrams?.toString() ?? '',
            unit: meal.carbohydrateGrams == null ? '' : 'g',
            detail: meal.label,
          ),
        for (final ketone in ketones)
          ReportLine(
            when: ketone.recordedAt,
            kind: l10n.ketones,
            value: ketone.value.toString(),
            unit: l10n.ketoneUnit,
            detail: ketone.notes ?? l10n.ketoneNoAdvice,
          ),
      ],
    );
    final bytes = switch (kind) {
      'xlsx' => buildXlsxReport(report),
      'pdf' => await buildPdfReport(report),
      _ => utf8.encode(buildCsvReport(report)),
    };
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/diabetes-companion-report.$kind');
    await file.writeAsBytes(bytes);
    await SharePlus.instance.share(ShareParams(files: [XFile(file.path)]));
  }
}

String _contextLabel(AppLocalizations l10n, GlucoseContext context) {
  return switch (context) {
    GlucoseContext.fasting => l10n.contextFasting,
    GlucoseContext.beforeMeal => l10n.contextBeforeMeal,
    GlucoseContext.afterMeal => l10n.contextAfterMeal,
    GlucoseContext.bedtime => l10n.contextBedtime,
    GlucoseContext.custom => l10n.contextCustom,
  };
}
