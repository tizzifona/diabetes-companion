import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/l10n_ext.dart';
import '../../core/providers.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/profile.dart';
import '../../domain/records.dart';
import '../../domain/units.dart';
import '../../domain/validation.dart';
import '../profile/profile_labels.dart';
import 'log_revision.dart';
import 'logging_widgets.dart';
import 'validation_text.dart';

class GlucosePage extends ConsumerWidget {
  const GlucosePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final readings = ref.watch(glucoseListProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabGlucose),
        actions: [
          TextButton(
            onPressed: () => context.push('/meals'),
            child: Text(l10n.openMeals),
          ),
          TextButton(
            onPressed: () => context.push('/ketones'),
            child: Text(l10n.openKetones),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/glucose/new'),
        icon: const Icon(Icons.add),
        label: Text(l10n.addGlucose),
      ),
      body: readings.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text(l10n.somethingWentWrong)),
        data: (items) {
          if (items.isEmpty) {
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
              children: [
                Text(
                  l10n.glucoseEmptyTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(l10n.glucoseEmptyBody),
              ],
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final reading = items[index];
              final unit = unitLabel(context.l10n, reading.unit);
              return Card(
                child: ListTile(
                  title: Text(
                    '${formatGlucose(reading.value, reading.unit)} $unit',
                    style: AppTheme.reading(
                      Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  subtitle: Text(
                    '${contextLabel(context, reading.context)} · ${formatWhen(context, reading.recordedAt)}\n${l10n.recordedUnit(unit)}',
                  ),
                  isThreeLine: true,
                  onTap: () => context.push('/glucose/entry/${reading.id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class GlucoseEditor extends ConsumerStatefulWidget {
  const GlucoseEditor({super.key, this.existingId});

  final String? existingId;

  @override
  ConsumerState<GlucoseEditor> createState() => _GlucoseEditorState();
}

class _GlucoseEditorState extends ConsumerState<GlucoseEditor> {
  final _value = TextEditingController();
  final _custom = TextEditingController();
  final _notes = TextEditingController();
  GlucoseContext _context = GlucoseContext.fasting;
  GlucoseUnit _unit = GlucoseUnit.mmolL;
  DateTime _when = DateTime.now();
  String? _mealId;
  String? _error;
  var _ready = false;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(profileControllerProvider).value;
    if (profile != null) _unit = profile.glucoseUnit;
  }

  @override
  void dispose() {
    _value.dispose();
    _custom.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final existingId = widget.existingId;
    if (existingId != null && !_ready) {
      final items =
          ref.watch(glucoseListProvider).value ?? const <GlucoseReading>[];
      final match = items.where((reading) => reading.id == existingId);
      if (match.isNotEmpty && _value.text.isEmpty) {
        final reading = match.first;
        _value.text = reading.value.toString();
        _context = reading.context;
        _unit = reading.unit;
        _when = reading.recordedAt.toLocal();
        _custom.text = reading.customContext ?? '';
        _notes.text = reading.notes ?? '';
        _mealId = reading.mealId;
        _ready = true;
      }
    }
    final meals = ref.watch(mealListProvider).value ?? const <Meal>[];
    return RecordScaffold(
      title: existingId == null ? l10n.addGlucose : l10n.editGlucose,
      onDelete: existingId == null ? null : () => _delete(existingId),
      onSave: _save,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.glucoseEmptyBody),
          const SizedBox(height: 16),
          TextField(
            controller: _value,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l10n.glucoseValue),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<GlucoseUnit>(
            initialValue: _unit,
            decoration: InputDecoration(labelText: l10n.glucoseUnit),
            items: [
              for (final unit in GlucoseUnit.values)
                DropdownMenuItem(
                  value: unit,
                  child: Text(unitLabel(l10n, unit)),
                ),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _unit = value);
            },
          ),
          const SizedBox(height: 8),
          Text(l10n.unitBody),
          const SizedBox(height: 12),
          DropdownButtonFormField<GlucoseContext>(
            initialValue: _context,
            decoration: InputDecoration(labelText: l10n.glucoseContext),
            items: [
              for (final value in GlucoseContext.values)
                DropdownMenuItem(
                  value: value,
                  child: Text(contextLabel(context, value)),
                ),
            ],
            onChanged: (value) {
              if (value != null) setState(() => _context = value);
            },
          ),
          if (_context == GlucoseContext.custom) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _custom,
              decoration: InputDecoration(labelText: l10n.customContextLabel),
            ),
          ],
          WhenTile(
            when: _when,
            onPick: () async {
              final picked = await pickDateTime(context, _when);
              if (picked != null) setState(() => _when = picked);
            },
          ),
          DropdownButtonFormField<String?>(
            initialValue: _mealId,
            decoration: InputDecoration(labelText: l10n.linkedMeal),
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.noMealLink)),
              for (final meal in meals)
                DropdownMenuItem(value: meal.id, child: Text(meal.label)),
            ],
            onChanged: (value) => setState(() => _mealId = value),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            decoration: InputDecoration(labelText: l10n.notes),
            minLines: 2,
            maxLines: 4,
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
    final parsed = parseUserNumber(_value.text);
    final failure = validateGlucose(
      value: parsed,
      unit: _unit,
      recordedAt: _when,
      now: DateTime.now(),
      context: _context,
      customContext: _custom.text,
    );
    if (failure != null) {
      setState(() => _error = validationText(context.l10n, failure));
      return;
    }
    final now = DateTime.now().toUtc();
    try {
      await ref
          .read(logStoreProvider)
          .saveGlucose(
            GlucoseReading(
              id: widget.existingId ?? const Uuid().v4(),
              profileId: profile.id,
              value: parsed!,
              unit: _unit,
              recordedAt: _when,
              context: _context,
              customContext: _custom.text,
              notes: _notes.text,
              mealId: _mealId,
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

  Future<void> _delete(String id) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteGlucoseTitle),
        content: Text(l10n.deleteRecordBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancelAction),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.deleteAction),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(logStoreProvider).deleteGlucose(id);
    ref.read(logRevisionProvider.notifier).bump();
    if (mounted) context.pop();
  }
}
