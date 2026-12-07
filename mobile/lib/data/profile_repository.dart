import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/profile.dart';
import 'app_database.dart';

abstract class ProfileRepository {
  Future<LocalProfile?> read();

  Future<void> save(LocalProfile profile);

  Future<void> clear();
}

class PreferencesProfileRepository implements ProfileRepository {
  PreferencesProfileRepository(this._preferences);

  final SharedPreferences _preferences;

  static const storageKey = 'local_profile';

  @override
  Future<LocalProfile?> read() async {
    final raw = _preferences.getString(storageKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }
    final decoded = jsonDecode(raw);
    if (decoded is! Map) {
      return null;
    }
    return LocalProfile.fromJson(decoded.cast<String, Object?>());
  }

  @override
  Future<void> save(LocalProfile profile) {
    return _preferences.setString(storageKey, jsonEncode(profile.toJson()));
  }

  @override
  Future<void> clear() {
    return _preferences.remove(storageKey);
  }
}

class DriftProfileRepository implements ProfileRepository {
  DriftProfileRepository(this._database, this._preferences);

  final AppDatabase _database;
  final SharedPreferences _preferences;

  @override
  Future<LocalProfile?> read() async {
    final row = await (_database.select(
      _database.userProfiles,
    )..where((table) => table.deleted.equals(false))).getSingleOrNull();
    if (row != null) {
      return _assemble(row);
    }
    final legacy = await PreferencesProfileRepository(_preferences).read();
    if (legacy == null) return null;
    await save(legacy);
    await _preferences.remove(PreferencesProfileRepository.storageKey);
    return legacy;
  }

  @override
  Future<void> save(LocalProfile profile) async {
    final now = DateTime.now().toUtc();
    final existing = await (_database.select(
      _database.userProfiles,
    )..where((table) => table.id.equals(profile.id))).getSingleOrNull();
    final diabetes = await (_database.select(
      _database.diabetesProfiles,
    )..where((table) => table.profileId.equals(profile.id))).getSingleOrNull();
    await _database.transaction(() async {
      await _database
          .into(_database.userProfiles)
          .insertOnConflictUpdate(
            UserProfilesCompanion.insert(
              id: profile.id,
              displayName: Value(profile.displayName),
              localeCode: profile.localeCode,
              theme: profile.theme.name,
              glucoseUnit: profile.glucoseUnit.name,
              insulinDoseUnit: profile.insulinDoseUnit,
              accountId: Value(profile.accountId),
              version: Value((existing?.version ?? 0) + 1),
              createdAt: existing?.createdAt ?? now,
              updatedAt: now,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
      await _database
          .into(_database.diabetesProfiles)
          .insertOnConflictUpdate(
            DiabetesProfilesCompanion.insert(
              id: diabetes?.id ?? '${profile.id}-context',
              profileId: profile.id,
              mode: profile.mode.name,
              startDate: const Value(null),
              version: Value((diabetes?.version ?? 0) + 1),
              createdAt: diabetes?.createdAt ?? now,
              updatedAt: now,
              syncState: const Value('pending'),
              deleted: const Value(false),
            ),
          );
    });
  }

  @override
  Future<void> clear() async {
    await _database.transaction(() async {
      for (final table in _database.allTables) {
        await _database.delete(table).go();
      }
    });
    await _preferences.remove(PreferencesProfileRepository.storageKey);
  }

  Future<LocalProfile> _assemble(UserProfileRow row) async {
    final diabetes =
        await (_database.select(_database.diabetesProfiles)..where(
              (table) =>
                  table.profileId.equals(row.id) & table.deleted.equals(false),
            ))
            .getSingleOrNull();
    return LocalProfile(
      id: row.id,
      displayName: row.displayName,
      mode: DiabetesMode.parse(diabetes?.mode ?? DiabetesMode.other.name),
      glucoseUnit: GlucoseUnit.parse(row.glucoseUnit),
      localeCode: supportedLocaleCodes.contains(row.localeCode)
          ? row.localeCode
          : 'en',
      theme: ThemeChoice.parse(row.theme),
      insulinDoseUnit: row.insulinDoseUnit,
      accountId: row.accountId,
    );
  }
}
