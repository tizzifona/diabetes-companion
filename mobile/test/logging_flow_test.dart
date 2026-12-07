import 'package:diabetes_companion/app.dart';
import 'package:diabetes_companion/core/providers.dart';
import 'package:diabetes_companion/data/app_database.dart';
import 'package:diabetes_companion/data/profile_repository.dart';
import 'package:diabetes_companion/domain/profile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MemoryProfiles implements ProfileRepository {
  LocalProfile? stored;

  @override
  Future<void> clear() async => stored = null;

  @override
  Future<LocalProfile?> read() async => stored;

  @override
  Future<void> save(LocalProfile profile) async => stored = profile;
}

void main() {
  testWidgets(
    'a glucose reading can be saved offline and shown with its unit',
    (tester) async {
      final database = AppDatabase.memory();
      addTearDown(database.close);
      final profiles = _MemoryProfiles()
        ..stored = const LocalProfile(
          id: 'profile',
          mode: DiabetesMode.type1,
          glucoseUnit: GlucoseUnit.mmolL,
          localeCode: 'en',
          theme: ThemeChoice.light,
        );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(database),
            profileRepositoryProvider.overrideWithValue(profiles),
          ],
          child: const DiabetesApp(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(NavigationDestination, 'Glucose'));
      await tester.pumpAndSettle();
      expect(find.text('No glucose readings yet'), findsOneWidget);

      await tester.tap(
        find.widgetWithText(FloatingActionButton, 'Add glucose'),
      );
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Glucose value'),
        '5,6',
      );
      await tester.drag(find.byType(ListView).last, const Offset(0, -600));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.textContaining('5.6'), findsWidgets);
      expect(find.textContaining('mmol/L'), findsWidgets);
      expect(find.textContaining('Entered as mmol/L'), findsOneWidget);
    },
  );
}
