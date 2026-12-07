import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/profile.dart';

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
