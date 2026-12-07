import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/app_database.dart';
import '../data/log_store.dart';
import '../data/profile_repository.dart';
import '../domain/profile.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  throw StateError('AppDatabase is provided from main.');
});

final logStoreProvider = Provider<LogStore>((ref) {
  return LogStore(ref.watch(databaseProvider));
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  throw StateError('ProfileRepository is provided from main.');
});

final profileControllerProvider =
    AsyncNotifierProvider<ProfileController, LocalProfile?>(
      ProfileController.new,
    );

class ProfileController extends AsyncNotifier<LocalProfile?> {
  @override
  Future<LocalProfile?> build() => ref.watch(profileRepositoryProvider).read();

  Future<void> save(LocalProfile profile) async {
    await ref.read(profileRepositoryProvider).save(profile);
    state = AsyncData(profile);
  }

  Future<void> clear() async {
    await ref.read(profileRepositoryProvider).clear();
    state = const AsyncData(null);
  }
}

/// Locale chosen during setup, before the profile is saved.
final draftLocaleProvider = NotifierProvider<DraftLocaleController, String?>(
  DraftLocaleController.new,
);

class DraftLocaleController extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String code) {
    if (supportedLocaleCodes.contains(code)) {
      state = code;
    }
  }
}
