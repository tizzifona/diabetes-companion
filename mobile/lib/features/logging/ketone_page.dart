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

class KetonePage extends ConsumerWidget {
  const KetonePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final readings = ref.watch(ketoneListProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.ketones)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/ketones/new'),
        icon: const Icon(Icons.add),
        label: Text(l10n.addKetone),
      ),
      body: readings.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text(l10n.somethingWentWrong)),
        data: (items) {
          if (items.isEmpty) return Center(child: Text(l10n.ketoneEmpty));
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final reading = items[index];
              return Card(
                child: ListTile(
                  title: Text(
                    '${reading.value} ${l10n.ketoneUnit}',
                    style: AppTheme.reading(
                      Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  subtitle: Text(
                    '${formatWhen(context, reading.recordedAt)}\n${l10n.ketoneNoAdvice}',
                  ),
                  isThreeLine: true,
                  onTap: () => context.push('/ketones/${reading.id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class KetoneEditor extends ConsumerStatefulWidget {
  const KetoneEditor({super.key, this.existingId});

  final String? existingId;

  @override
  ConsumerState<KetoneEditor> createState() => _KetoneEditorState();
}

class _KetoneEditorState extends ConsumerState<KetoneEditor> {
  final _value = TextEditingController();
  final _notes = TextEditingController();
  DateTime _when = DateTime.now();
  String? _error;
  var _loaded = false;

  @override
  void dispose() {
    _value.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final id = widget.existingId;
    if (id != null && !_loaded) {
      final items =
          ref.watch(ketoneListProvider).value ?? const <KetoneReading>[];
      final match = items.where((reading) => reading.id == id);
      if (match.isNotEmpty) {
        _value.text = match.first.value.toString();
        _notes.text = match.first.notes ?? '';
        _when = match.first.recordedAt.toLocal();
        _loaded = true;
      }
    }
    return RecordScaffold(
      title: id == null ? l10n.addKetone : l10n.editKetone,
      onSave: _save,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.ketoneNoAdvice),
          const SizedBox(height: 16),
          TextField(
            controller: _value,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.ketoneValue,
              suffixText: l10n.ketoneUnit,
            ),
          ),
          WhenTile(
            when: _when,
            onPick: () async {
              final picked = await pickDateTime(context, _when);
              if (picked != null) setState(() => _when = picked);
            },
          ),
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

  Future<void> _save() async {
    final profile = ref.read(profileControllerProvider).value;
    if (profile == null) return;
    final parsed = parseUserNumber(_value.text);
    final failure = validateKetone(
      value: parsed,
      recordedAt: _when,
      now: DateTime.now(),
    );
    if (failure != null) {
      setState(() => _error = validationText(context.l10n, failure));
      return;
    }
    final now = DateTime.now().toUtc();
    try {
      await ref
          .read(logStoreProvider)
          .saveKetone(
            KetoneReading(
              id: widget.existingId ?? const Uuid().v4(),
              profileId: profile.id,
              value: parsed!,
              recordedAt: _when,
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
