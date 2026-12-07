import 'package:diabetes_companion/app.dart';
import 'package:diabetes_companion/core/providers.dart';
import 'package:diabetes_companion/data/app_database.dart';
import 'package:diabetes_companion/data/profile_repository.dart';
import 'package:diabetes_companion/domain/profile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class MemoryProfileRepository implements ProfileRepository {
  LocalProfile? stored;

  @override
  Future<void> clear() async => stored = null;

  @override
  Future<LocalProfile?> read() async => stored;

  @override
  Future<void> save(LocalProfile profile) async => stored = profile;
}

void main() {
  testWidgets('setup explains the safety boundary before an account exists', (
    tester,
  ) async {
    final database = AppDatabase.memory();
    addTearDown(database.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(database),
          profileRepositoryProvider.overrideWithValue(
            MemoryProfileRepository(),
          ),
        ],
        child: const DiabetesApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('does not diagnose'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('a saved guest profile opens the home tab', (tester) async {
    final repository = MemoryProfileRepository()
      ..stored = const LocalProfile(
        id: 'profile-1',
        mode: DiabetesMode.type1,
        glucoseUnit: GlucoseUnit.mmolL,
        localeCode: 'en',
        theme: ThemeChoice.light,
      );

    final database = AppDatabase.memory();
    addTearDown(database.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(database),
          profileRepositoryProvider.overrideWithValue(repository),
        ],
        child: const DiabetesApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Nothing recorded today'), findsOneWidget);
    expect(find.text('Glucose'), findsWidgets);
  });
}
