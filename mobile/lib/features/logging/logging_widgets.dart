import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n_ext.dart';
import '../../domain/records.dart';

String formatWhen(BuildContext context, DateTime time) {
  final locale = Localizations.localeOf(context).toString();
  return DateFormat.yMMMd(locale).add_Hm().format(time.toLocal());
}

String contextLabel(BuildContext context, GlucoseContext value) {
  final l10n = context.l10n;
  return switch (value) {
    GlucoseContext.fasting => l10n.contextFasting,
    GlucoseContext.beforeMeal => l10n.contextBeforeMeal,
    GlucoseContext.afterMeal => l10n.contextAfterMeal,
    GlucoseContext.bedtime => l10n.contextBedtime,
    GlucoseContext.custom => l10n.contextCustom,
  };
}

Future<DateTime?> pickDateTime(BuildContext context, DateTime initial) async {
  final date = await showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime(2000),
    lastDate: DateTime.now().add(const Duration(days: 1)),
  );
  if (date == null || !context.mounted) return null;
  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(initial),
  );
  if (time == null) return null;
  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}

class WhenTile extends StatelessWidget {
  const WhenTile({super.key, required this.when, required this.onPick});

  final DateTime when;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(context.l10n.glucoseWhen),
      subtitle: Text(formatWhen(context, when)),
      trailing: const Icon(Icons.schedule),
      onTap: onPick,
    );
  }
}

class RecordScaffold extends StatelessWidget {
  const RecordScaffold({
    super.key,
    required this.title,
    required this.body,
    required this.onSave,
    this.onDelete,
  });

  final String title;
  final Widget body;
  final VoidCallback onSave;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          if (onDelete != null)
            IconButton(
              tooltip: l10n.deleteAction,
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          body,
          const SizedBox(height: 24),
          FilledButton(onPressed: onSave, child: Text(l10n.saveAction)),
        ],
      ),
    );
  }
}
