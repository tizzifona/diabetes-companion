import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/l10n_ext.dart';
import '../../core/providers.dart';
import '../../domain/profile.dart';
import '../../domain/records.dart';
import '../../domain/validation.dart';
import '../logging/log_revision.dart';
import '../logging/validation_text.dart';
import 'profile_labels.dart';

class TargetsPage extends ConsumerStatefulWidget {
  const TargetsPage({super.key});

  @override
  ConsumerState<TargetsPage> createState() => _TargetsPageState();
}

class _TargetsPageState extends ConsumerState<TargetsPage> {
  final _low = TextEditingController();
  final _high = TextEditingController();
  final _source = TextEditingController();
  GlucoseContext? _context;
  String? _error;

  @override
  void dispose() {
    _low.dispose();
    _high.dispose();
    _source.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profile = ref.watch(profileControllerProvider).value;
    final targets = ref.watch(targetListProvider).value ?? const <TargetSet>[];
    final unit = profile?.glucoseUnit ?? GlucoseUnit.mmolL;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.targets)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(l10n.targetContextHelp),
          const SizedBox(height: 8),
          if (targets.isEmpty) Text(l10n.noTargets),
          for (final target in targets)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                '${target.low}–${target.high} ${unitLabel(l10n, target.unit)}',
              ),
              subtitle: Text(
                '${target.context == null ? l10n.targetGeneral : target.context!.name}\n${target.sourceNote}',
              ),
            ),
          const SizedBox(height: 16),
          Text(l10n.addTarget, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          TextField(
            controller: _low,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: '${l10n.targetLow} (${unitLabel(l10n, unit)})',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _high,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: '${l10n.targetHigh} (${unitLabel(l10n, unit)})',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _source,
            decoration: InputDecoration(
              labelText: l10n.targetSource,
              helperText: l10n.targetSourceHint,
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 12),
          FilledButton(
            onPressed: profile == null ? null : () => _save(profile),
            child: Text(l10n.saveAction),
          ),
        ],
      ),
    );
  }

  Future<void> _save(LocalProfile profile) async {
    final failure = validateTarget(
      low: parseUserNumber(_low.text),
      high: parseUserNumber(_high.text),
      sourceNote: _source.text,
    );
    if (failure != null) {
      setState(() => _error = validationText(context.l10n, failure));
      return;
    }
    final now = DateTime.now().toUtc();
    await ref
        .read(logStoreProvider)
        .saveTarget(
          TargetSet(
            id: const Uuid().v4(),
            profileId: profile.id,
            context: _context,
            low: parseUserNumber(_low.text)!,
            high: parseUserNumber(_high.text)!,
            unit: profile.glucoseUnit,
            effectiveFrom: now,
            sourceNote: _source.text,
            version: 1,
            createdAt: now,
            updatedAt: now,
          ),
        );
    ref.read(logRevisionProvider.notifier).bump();
    _low.clear();
    _high.clear();
    _source.clear();
    setState(() => _error = null);
  }
}
