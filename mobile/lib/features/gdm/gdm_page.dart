import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/l10n_ext.dart';
import '../../core/providers.dart';
import '../../domain/gdm.dart';
import '../../domain/records.dart';
import '../logging/log_revision.dart';

class GdmPage extends ConsumerStatefulWidget {
  const GdmPage({super.key});

  @override
  ConsumerState<GdmPage> createState() => _GdmPageState();
}

class _GdmPageState extends ConsumerState<GdmPage> {
  final _notes = TextEditingController();
  final _interval = TextEditingController(text: '60');
  DateTime? _due;
  var _loaded = false;

  @override
  void dispose() {
    _notes.dispose();
    _interval.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profile = ref.watch(profileControllerProvider).value;
    final pregnancy = ref.watch(pregnancyProvider).value;
    final slots =
        ref.watch(slotListProvider).value ?? const <MeasurementSlot>[];
    if (!_loaded && pregnancy != null) {
      _notes.text = pregnancy.notes ?? '';
      _interval.text = pregnancy.postMealIntervalMinutes.toString();
      _due = pregnancy.dueDate?.toLocal();
      _loaded = true;
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.gdmTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(l10n.gdmIntro),
          const SizedBox(height: 8),
          Text(l10n.modeGestationalNote),
          const SizedBox(height: 16),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.dueDate),
            subtitle: Text(
              _due == null
                  ? l10n.dueDateOptional
                  : MaterialLocalizations.of(context).formatFullDate(_due!),
            ),
            trailing: _due == null
                ? null
                : TextButton(
                    onPressed: () => setState(() => _due = null),
                    child: Text(l10n.clearDueDate),
                  ),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate:
                    _due ?? DateTime.now().add(const Duration(days: 120)),
                firstDate: DateTime.now().subtract(const Duration(days: 300)),
                lastDate: DateTime.now().add(const Duration(days: 400)),
              );
              if (picked != null) setState(() => _due = picked);
            },
          ),
          TextField(
            controller: _interval,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: l10n.postMealInterval,
              helperText: l10n.postMealIntervalHelp,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            minLines: 2,
            maxLines: 4,
            decoration: InputDecoration(labelText: l10n.appointmentNotes),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: profile == null
                ? null
                : () => _save(profile.id, pregnancy),
            child: Text(l10n.saveAction),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.measurementSlots,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (slots.isEmpty) Text(l10n.gdmNoSchedule),
          for (final slot in slots)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(slot.label),
              subtitle: Text(
                slot.enabled ? l10n.reminderEnabled : l10n.reminderPaused,
              ),
            ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: profile == null ? null : () => _applyStarter(profile.id),
            child: Text(l10n.useStarterTemplate),
          ),
        ],
      ),
    );
  }

  Future<void> _save(String profileId, PregnancyDetails? existing) async {
    final minutes = int.tryParse(_interval.text.trim()) ?? -1;
    final now = DateTime.now().toUtc();
    await ref
        .read(logStoreProvider)
        .savePregnancy(
          PregnancyDetails(
            id: existing?.id ?? const Uuid().v4(),
            profileId: profileId,
            dueDate: _due,
            postMealIntervalMinutes: minutes,
            notes: _notes.text,
            version: 1,
            createdAt: existing?.createdAt ?? now,
            updatedAt: now,
          ),
        );
    ref.read(logRevisionProvider.notifier).bump();
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.savedMessage)));
    }
  }

  Future<void> _applyStarter(String profileId) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.useStarterTemplate),
        content: Text(l10n.starterTemplateWarning),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancelAction),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.continueAction),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final now = DateTime.now().toUtc();
    final slots = starterMeasurementSlots(
      profileId: profileId,
      fastingLabel: l10n.contextFasting,
      afterBreakfastLabel: l10n.contextAfterMeal,
      afterLunchLabel: l10n.contextAfterMeal,
      afterDinnerLabel: l10n.contextAfterMeal,
      now: now,
      newId: const Uuid().v4,
    );
    final store = ref.read(logStoreProvider);
    for (final slot in slots) {
      await store.saveSlot(slot);
    }
    ref.read(logRevisionProvider.notifier).bump();
  }
}
