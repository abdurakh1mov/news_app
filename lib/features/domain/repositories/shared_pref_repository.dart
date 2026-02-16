import 'package:flutter/material.dart';

abstract interface class SharedPrefRepository {
  Future<void> setThemeMode(ThemeMode mode);
  ThemeMode getThemeMode();
  Future<void> loggedIn(bool value);
  Future<bool> isLoggedIn();
  Future<void> clearUserData();
}
