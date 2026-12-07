import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/l10n_ext.dart';
import '../../core/providers.dart';
import '../../domain/records.dart';
import '../../domain/validation.dart';
import 'log_revision.dart';
import 'logging_widgets.dart';
import 'validation_text.dart';

class MealPage extends ConsumerWidget {
  const MealPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final meals = ref.watch(mealListProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.meals)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/meals/new'),
        icon: const Icon(Icons.add),
        label: Text(l10n.addMeal),
      ),
      body: meals.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text(l10n.somethingWentWrong)),
        data: (items) {
          if (items.isEmpty) {
            return Center(child: Text(l10n.mealEmpty));
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final meal = items[index];
              final carbs = meal.carbohydrateGrams;
              return Card(
                child: ListTile(
                  title: Text(meal.label),
                  subtitle: Text(
                    [
                      formatWhen(context, meal.recordedAt),
                      if (carbs != null) '${l10n.mealCarbs}: $carbs',
                      if (meal.foods != null) meal.foods!,
                    ].join('\n'),
                  ),
                  onTap: () => context.push('/meals/${meal.id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class MealEditor extends ConsumerStatefulWidget {
  const MealEditor({super.key, this.existingId});

  final String? existingId;

  @override
  ConsumerState<MealEditor> createState() => _MealEditorState();
}

class _MealEditorState extends ConsumerState<MealEditor> {
  final _label = TextEditingController();
  final _foods = TextEditingController();
  final _carbs = TextEditingController();
  final _notes = TextEditingController();
  DateTime _when = DateTime.now();
  String? _error;

  @override
  void dispose() {
    _label.dispose();
    _foods.dispose();
    _carbs.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    _loadExisting();
    return RecordScaffold(
      title: widget.existingId == null ? l10n.addMeal : l10n.editMeal,
      onSave: _save,
      body: Column(
        children: [
          TextField(
            controller: _label,
            decoration: InputDecoration(labelText: l10n.mealLabel),
          ),
          const SizedBox(height: 12),
          WhenTile(
            when: _when,
            onPick: () async {
              final picked = await pickDateTime(context, _when);
              if (picked != null) setState(() => _when = picked);
            },
          ),
          TextField(
            controller: _foods,
            decoration: InputDecoration(
              labelText: '${l10n.mealFoods} (${l10n.optional})',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _carbs,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: '${l10n.mealCarbs} (${l10n.optional})',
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

  var _loaded = false;

  void _loadExisting() {
    final id = widget.existingId;
    if (id == null || _loaded) return;
    final items = ref.watch(mealListProvider).value ?? const <Meal>[];
    final match = items.where((meal) => meal.id == id);
    if (match.isEmpty) return;
    final meal = match.first;
    _label.text = meal.label;
    _foods.text = meal.foods ?? '';
    _carbs.text = meal.carbohydrateGrams?.toString() ?? '';
    _notes.text = meal.notes ?? '';
    _when = meal.recordedAt.toLocal();
    _loaded = true;
  }

  Future<void> _save() async {
    final profile = ref.read(profileControllerProvider).value;
    if (profile == null) return;
    final carbsText = _carbs.text.trim();
    final carbs = carbsText.isEmpty ? null : parseUserNumber(carbsText);
    final failure = validateMeal(
      label: _label.text,
      carbohydrateGrams: carbs,
      carbsProvided: carbsText.isNotEmpty,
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
          .saveMeal(
            Meal(
              id: widget.existingId ?? const Uuid().v4(),
              profileId: profile.id,
              recordedAt: _when,
              label: _label.text,
              foods: _foods.text,
              carbohydrateGrams: carbs,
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
