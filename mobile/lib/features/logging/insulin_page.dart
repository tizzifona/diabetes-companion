import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/l10n_ext.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/records.dart';
import '../../domain/validation.dart';
import 'log_revision.dart';
import 'logging_widgets.dart';
import 'validation_text.dart';

class InsulinPage extends ConsumerWidget {
  const InsulinPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final types = ref.watch(insulinTypeListProvider);
    final events = ref.watch(insulinEventListProvider);
    final reminders = ref.watch(reminderListProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabInsulin)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(l10n.insulinEmptyBody),
          const SizedBox(height: 16),
          Text(l10n.reminderPromptNote),
          const SizedBox(height: 20),
          _SectionTitle(l10n.insulinTypes),
          ..._typeTiles(context, types),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => context.push('/insulin/type/new'),
            child: Text(l10n.addType),
          ),
          const SizedBox(height: 20),
          _SectionTitle(l10n.doseHistory),
          ..._eventTiles(context, events, types.value ?? const []),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () {
              if ((types.value ?? const []).isEmpty) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(l10n.noTypesYet)));
                return;
              }
              context.push('/insulin/dose/new');
            },
            child: Text(l10n.addInsulin),
          ),
          const SizedBox(height: 20),
          _SectionTitle(l10n.insulinReminders),
          ..._reminderTiles(context, ref, reminders),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => context.push('/insulin/reminder/new'),
            child: Text(l10n.insulinReminders),
          ),
        ],
      ),
    );
  }

  List<Widget> _typeTiles(
    BuildContext context,
    AsyncValue<List<InsulinType>> types,
  ) {
    return types.maybeWhen(
      data: (items) => [
        for (final type in items)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(type.name),
            subtitle: Text(type.category ?? context.l10n.optional),
            onTap: () => context.push('/insulin/type/${type.id}'),
          ),
      ],
      orElse: () => const [LinearProgressIndicator()],
    );
  }

  List<Widget> _eventTiles(
    BuildContext context,
    AsyncValue<List<InsulinEvent>> events,
    List<InsulinType> types,
  ) {
    return events.maybeWhen(
      data: (items) {
        if (items.isEmpty) return [Text(context.l10n.insulinEmptyTitle)];
        return [
          for (final event in items)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                '${event.dose} ${event.unit}',
                style: AppTheme.reading(
                  Theme.of(context).textTheme.titleMedium,
                ),
              ),
              subtitle: Text(
                '${types.where((type) => type.id == event.insulinTypeId).map((type) => type.name).firstOrNull ?? ''}\n${formatWhen(context, event.recordedAt)} · ${context.l10n.recordedDose}',
              ),
              isThreeLine: true,
            ),
        ];
      },
      orElse: () => const [LinearProgressIndicator()],
    );
  }

  List<Widget> _reminderTiles(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<Reminder>> reminders,
  ) {
    final l10n = context.l10n;
    final today = _todayKey(DateTime.now());
    return reminders.maybeWhen(
      data: (items) {
        if (items.isEmpty) return [Text(l10n.noReminders)];
        return [
          for (final reminder in items)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(reminder.title),
              subtitle: Text(
                '${_clock(reminder.minutesFromMidnight)} · ${reminder.paused ? l10n.reminderPaused : l10n.plannedReminder}'
                '${reminder.enabled ? '' : ' · ${l10n.reminderEnabled}: off'}',
              ),
              trailing: reminder.acknowledgedOn == today
                  ? Text(l10n.acknowledgedToday)
                  : TextButton(
                      onPressed: () async {
                        await ref
                            .read(logStoreProvider)
                            .acknowledgeReminder(reminder.id, today);
                        ref.read(logRevisionProvider.notifier).bump();
                      },
                      child: Text(l10n.acknowledgeReminder),
                    ),
            ),
        ];
      },
      orElse: () => const [LinearProgressIndicator()],
    );
  }
}

class InsulinTypeEditor extends ConsumerStatefulWidget {
  const InsulinTypeEditor({super.key, this.existingId});

  final String? existingId;

  @override
  ConsumerState<InsulinTypeEditor> createState() => _InsulinTypeEditorState();
}

class _InsulinTypeEditorState extends ConsumerState<InsulinTypeEditor> {
  final _name = TextEditingController();
  final _category = TextEditingController();
  String? _error;
  var _loaded = false;

  @override
  void dispose() {
    _name.dispose();
    _category.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final id = widget.existingId;
    if (id != null && !_loaded) {
      final items =
          ref.watch(insulinTypeListProvider).value ?? const <InsulinType>[];
      final match = items.where((type) => type.id == id);
      if (match.isNotEmpty) {
        _name.text = match.first.name;
        _category.text = match.first.category ?? '';
        _loaded = true;
      }
    }
    return RecordScaffold(
      title: id == null ? l10n.addType : l10n.editType,
      onSave: _save,
      body: Column(
        children: [
          TextField(
            controller: _name,
            decoration: InputDecoration(labelText: l10n.insulinName),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _category,
            decoration: InputDecoration(
              labelText: '${l10n.insulinCategory} (${l10n.optional})',
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _save() async {
    final profile = ref.read(profileControllerProvider).value;
    if (profile == null) return;
    final failure = validateInsulinTypeName(_name.text);
    if (failure != null) {
      setState(() => _error = validationText(context.l10n, failure));
      return;
    }
    final now = DateTime.now().toUtc();
    await ref
        .read(logStoreProvider)
        .saveInsulinType(
          InsulinType(
            id: widget.existingId ?? const Uuid().v4(),
            profileId: profile.id,
            name: _name.text,
            category: _category.text,
            version: 1,
            createdAt: now,
            updatedAt: now,
          ),
        );
    ref.read(logRevisionProvider.notifier).bump();
    if (mounted) context.pop();
  }
}

class InsulinDoseEditor extends ConsumerStatefulWidget {
  const InsulinDoseEditor({super.key});

  @override
  ConsumerState<InsulinDoseEditor> createState() => _InsulinDoseEditorState();
}

class _InsulinDoseEditorState extends ConsumerState<InsulinDoseEditor> {
  final _dose = TextEditingController();
  final _unit = TextEditingController(text: 'IU');
  final _site = TextEditingController();
  final _notes = TextEditingController();
  String? _typeId;
  DateTime _when = DateTime.now();
  String? _error;

  @override
  void dispose() {
    _dose.dispose();
    _unit.dispose();
    _site.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final types =
        ref.watch(insulinTypeListProvider).value ?? const <InsulinType>[];
    _typeId ??= types.isEmpty ? null : types.first.id;
    return RecordScaffold(
      title: l10n.addInsulin,
      onSave: () => _save(types),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.insulinDoseUnitHint),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _typeId,
            decoration: InputDecoration(labelText: l10n.insulinName),
            items: [
              for (final type in types)
                DropdownMenuItem(value: type.id, child: Text(type.name)),
            ],
            onChanged: (value) => setState(() => _typeId = value),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _dose,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l10n.insulinDose),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _unit,
            decoration: InputDecoration(labelText: l10n.doseUnit),
          ),
          WhenTile(
            when: _when,
            onPick: () async {
              final picked = await pickDateTime(context, _when);
              if (picked != null) setState(() => _when = picked);
            },
          ),
          TextField(
            controller: _site,
            decoration: InputDecoration(
              labelText: '${l10n.injectionSite} (${l10n.optional})',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            decoration: InputDecoration(labelText: l10n.notes),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _save(List<InsulinType> types) async {
    final profile = ref.read(profileControllerProvider).value;
    if (profile == null) return;
    final failure = validateInsulinDose(
      dose: parseUserNumber(_dose.text),
      recordedAt: _when,
      now: DateTime.now(),
      typeId: _typeId,
    );
    if (failure != null) {
      setState(() => _error = validationText(context.l10n, failure));
      return;
    }
    final now = DateTime.now().toUtc();
    try {
      await ref
          .read(logStoreProvider)
          .saveInsulinEvent(
            InsulinEvent(
              id: const Uuid().v4(),
              profileId: profile.id,
              insulinTypeId: _typeId!,
              dose: parseUserNumber(_dose.text)!,
              unit: _unit.text,
              recordedAt: _when,
              site: _site.text,
              notes: _notes.text,
              version: 1,
              createdAt: now,
              updatedAt: now,
            ),
          );
      ref.read(logRevisionProvider.notifier).bump();
      if (mounted) context.pop();
    } on ValidationException catch (error) {
      setState(() => _error = validationText(context.l10n, error.failure));
    }
  }
}

class ReminderEditor extends ConsumerStatefulWidget {
  const ReminderEditor({super.key});

  @override
  ConsumerState<ReminderEditor> createState() => _ReminderEditorState();
}

class _ReminderEditorState extends ConsumerState<ReminderEditor> {
  final _title = TextEditingController();
  TimeOfDay _time = const TimeOfDay(hour: 7, minute: 0);
  int _days = 127;
  var _enabled = true;
  var _paused = false;
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = [
      l10n.dayMon,
      l10n.dayTue,
      l10n.dayWed,
      l10n.dayThu,
      l10n.dayFri,
      l10n.daySat,
      l10n.daySun,
    ];
    return RecordScaffold(
      title: l10n.insulinReminders,
      onSave: _save,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.reminderPromptNote),
          const SizedBox(height: 12),
          TextField(
            controller: _title,
            decoration: InputDecoration(labelText: l10n.reminderTitleLabel),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.reminderTime),
            subtitle: Text(_time.format(context)),
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: _time,
              );
              if (picked != null) setState(() => _time = picked);
            },
          ),
          Text(l10n.reminderDays),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              for (var index = 0; index < labels.length; index++)
                FilterChip(
                  label: Text(labels[index]),
                  selected: (_days & (1 << index)) != 0,
                  onSelected: (selected) {
                    setState(() {
                      _days = selected
                          ? _days | (1 << index)
                          : _days & ~(1 << index);
                    });
                  },
                ),
            ],
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.reminderEnabled),
            value: _enabled,
            onChanged: (value) => setState(() => _enabled = value),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.reminderPaused),
            value: _paused,
            onChanged: (value) => setState(() => _paused = value),
          ),
          if (_error != null)
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    final profile = ref.read(profileControllerProvider).value;
    if (profile == null) return;
    final minutes = _time.hour * 60 + _time.minute;
    final failure = validateReminder(
      title: _title.text,
      minutesFromMidnight: minutes,
      daysMask: _days,
    );
    if (failure != null) {
      setState(() => _error = validationText(context.l10n, failure));
      return;
    }
    final now = DateTime.now().toUtc();
    await ref
        .read(logStoreProvider)
        .saveReminder(
          Reminder(
            id: const Uuid().v4(),
            profileId: profile.id,
            kind: ReminderKind.insulin,
            title: _title.text,
            minutesFromMidnight: minutes,
            daysMask: _days,
            enabled: _enabled,
            paused: _paused,
            version: 1,
            createdAt: now,
            updatedAt: now,
          ),
        );
    ref.read(logRevisionProvider.notifier).bump();
    if (mounted) context.pop();
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}

String _clock(int minutes) {
  final hour = (minutes ~/ 60).toString().padLeft(2, '0');
  final minute = (minutes % 60).toString().padLeft(2, '0');
  return '$hour:$minute';
}

String _todayKey(DateTime time) {
  final local = time.toLocal();
  final month = local.month.toString().padLeft(2, '0');
  final day = local.day.toString().padLeft(2, '0');
  return '${local.year}-$month-$day';
}
