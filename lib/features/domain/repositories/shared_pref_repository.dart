import 'package:flutter/material.dart';

abstract interface class SharedPrefRepository {
  ThemeMode getThemeMode();
  ThemeMode setThemeMode({required ThemeMode mode});
  Future<void> loggedIn(bool value);
  Future<bool> isLoggedIn();
  Future<void> clearUserData();
  Future<String> getLanguage();
  Future<void> setLanguage({required String language});
}
