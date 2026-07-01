import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../features/preferences/domain/entities/user_preferences.dart';

class LocalStorageService {
  static const String _onboardingKey = 'onboardingCompleted';
  static const String _preferencesKey = 'userPreferences';
  static const String _cachedTrendsKey = 'cachedTrends';

  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  bool get isOnboardingCompleted => _prefs.getBool(_onboardingKey) ?? false;

  Future<void> setOnboardingCompleted(bool value) async {
    await _prefs.setBool(_onboardingKey, value);
  }

  UserPreferences getUserPreferences() {
    final jsonString = _prefs.getString(_preferencesKey);
    if (jsonString == null) {
      return UserPreferences.defaults();
    }
    return UserPreferences.fromJson(
      jsonDecode(jsonString) as Map<String, dynamic>,
    );
  }

  Future<void> saveUserPreferences(UserPreferences preferences) async {
    await _prefs.setString(
      _preferencesKey,
      jsonEncode(preferences.toJson()),
    );
  }

  Future<void> saveCachedTrends(String jsonData) async {
    await _prefs.setString(_cachedTrendsKey, jsonData);
  }

  String? getCachedTrends() => _prefs.getString(_cachedTrendsKey);

  Future<void> clearAll() async {
    await _prefs.remove(_onboardingKey);
    await _prefs.remove(_preferencesKey);
    await _prefs.remove(_cachedTrendsKey);
  }
}
