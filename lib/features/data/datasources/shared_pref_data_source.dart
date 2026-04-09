import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class SharedPrefDataSource {
  Future<void> saveThemeMode(ThemeMode mode);
  ThemeMode getThemeMode();
  Future<void> clearUserData();
  Future<void> loggedIn(bool value);
  Future<bool> isLoggedIn();
  Future<String> getLanguage();
  Future<void> setLanguage({required String language});
}

@LazySingleton(as: SharedPrefDataSource)
class SettingsLocalDataSourceImpl implements SharedPrefDataSource {
  SettingsLocalDataSourceImpl(this._prefs);
  final SharedPreferences _prefs;

  static const String _themeKey = 'theme_mode';
  static const String _loggedInKey = 'is_logged_in';
  static const String _languageKey = 'language';

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    await _prefs.setString(_themeKey, mode.name);
  }

  @override
  ThemeMode getThemeMode() {
    final themeString = _prefs.getString(_themeKey);

    if (themeString == null) return ThemeMode.system;

    return ThemeMode.values.firstWhere(
      (e) => e.name == themeString,
      orElse: () => ThemeMode.system,
    );
  }

  @override
  Future<void> clearUserData() {
    return _prefs.remove(_loggedInKey);
  }

  @override
  Future<void> loggedIn(bool value) {
    return _prefs.setBool(_loggedInKey, value);
  }

  @override
  Future<bool> isLoggedIn() async {
    return _prefs.getBool(_loggedInKey) ?? false;
  }

  @override
  Future<String> getLanguage() async {
    return _prefs.getString(_languageKey) ?? 'en';
  }

  @override
  Future<void> setLanguage({required String language}) async {
    await _prefs.setString(_languageKey, language);
  }
}
