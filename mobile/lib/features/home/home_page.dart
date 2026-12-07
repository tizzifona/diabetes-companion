import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n_ext.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/records.dart';
import '../../domain/summary.dart';
import '../../domain/units.dart';
import '../logging/log_revision.dart';
import '../logging/logging_widgets.dart';
import '../profile/profile_labels.dart';
import '../../widgets/safety_notice.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profile = ref.watch(profileControllerProvider).value;
    final readings =
        ref.watch(glucoseListProvider).value ?? const <GlucoseReading>[];
    final reminders =
        ref.watch(reminderListProvider).value ?? const <Reminder>[];
    final slots =
        ref.watch(slotListProvider).value ?? const <MeasurementSlot>[];
    final todayReadings = readings
        .where((reading) => _sameLocalDay(reading.recordedAt, DateTime.now()))
        .toList();
    final latest = todayReadings.isEmpty ? null : todayReadings.first;
    final due = reminders.where((reminder) {
      return reminder.enabled &&
          !reminder.paused &&
          reminder.includesWeekday(DateTime.now().weekday);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabHome)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(
            profile?.displayName?.isNotEmpty == true
                ? profile!.displayName!
                : l10n.today,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          const SafetyNotice(),
          const SizedBox(height: 16),
          Text(
            l10n.quickActions,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(
                label: Text(l10n.addGlucose),
                onPressed: () => context.push('/glucose/new'),
              ),
              ActionChip(
                label: Text(l10n.addInsulin),
                onPressed: () => context.push('/insulin/dose/new'),
              ),
              ActionChip(
                label: Text(l10n.addMeal),
                onPressed: () => context.push('/meals/new'),
              ),
              ActionChip(
                label: Text(l10n.addKetone),
                onPressed: () => context.push('/ketones/new'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            l10n.lastGlucose,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (latest == null)
            Text(l10n.noReadingsToday)
          else
            Text(
              '${formatGlucose(latest.value, latest.unit)} ${unitLabel(l10n, latest.unit)} · ${contextLabel(context, latest.context)}',
              style: AppTheme.reading(
                Theme.of(context).textTheme.headlineSmall,
              ),
            ),
          if (todayReadings.isEmpty) ...[
            const SizedBox(height: 8),
            Text(
              l10n.homeEmptyTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(l10n.homeEmptyBody),
          ],
          const SizedBox(height: 20),
          Text(
            l10n.nextReminders,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (due.isEmpty)
            Text(l10n.noReminders)
          else
            for (final reminder in due)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(reminder.title),
                subtitle: Text(l10n.plannedReminder),
              ),
          if (profile?.isGestational == true) ...[
            const SizedBox(height: 12),
            Text(
              l10n.gdmSchedule,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (slots.isEmpty)
              Text(l10n.gdmNoSchedule)
            else
              for (final slot in slots.where((slot) => slot.enabled))
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(slot.label),
                  subtitle: Text(
                    slotIsRecorded(slot, todayReadings)
                        ? l10n.gdmSlotDone
                        : l10n.gdmSlotOpen,
                  ),
                  trailing: Icon(
                    slotIsRecorded(slot, todayReadings)
                        ? Icons.check_circle_outline
                        : Icons.radio_button_unchecked,
                  ),
                  onTap: () => context.push('/glucose/new'),
                ),
            TextButton(
              onPressed: () => context.push('/gdm'),
              child: Text(l10n.openGdm),
            ),
          ],
        ],
      ),
    );
  }
}

bool _sameLocalDay(DateTime left, DateTime right) {
  final a = left.toLocal();
  final b = right.toLocal();
  return a.year == b.year && a.month == b.month && a.day == b.day;
}
