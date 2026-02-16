import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/features/data/datasources/shared_pref_data_source.dart';
import 'package:news_app/features/domain/repositories/shared_pref_repository.dart';

@LazySingleton(as: SharedPrefRepository)
class SettingsRepositoryImpl implements SharedPrefRepository {
  SettingsRepositoryImpl(this._dataSource);
  final SharedPrefDataSource _dataSource;

  @override
  Future<void> setThemeMode(ThemeMode mode) async {
    await _dataSource.saveThemeMode(mode);
  }

  @override
  ThemeMode getThemeMode() {
    return _dataSource.getThemeMode();
  }

  @override
  Future<bool> isLoggedIn() {
    return _dataSource.isLoggedIn();
  }

  @override
  Future<void> loggedIn(bool value) {
    return _dataSource.loggedIn(value);
  }

  @override
  Future<void> clearUserData() {
    return _dataSource.clearUserData();
  }
}
