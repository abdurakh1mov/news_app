import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/features/domain/repositories/shared_pref_repository.dart';

part 'settings_state.dart';
part 'settings_cubit.freezed.dart';

@singleton
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._storage) : super(const _SettingsState()) {
    _init();
  }

  final SharedPrefRepository _storage;

  Future<void> _init() async {
    // Saqlangan tilni olish
    var savedLang = await _storage.getLanguage();

    // Agar til null yoki bo‘sh bo‘lsa → qurilma tilini olish va storagega yozish
    if (savedLang.trim().isEmpty) {
      final systemLang =
          WidgetsBinding.instance.platformDispatcher.locale.languageCode;
      savedLang = systemLang;
      // await _storage.setLanguage(systemLang);
    }

    // Locale obyektini yaratish
    final locale = Locale(savedLang);

    // Saqlangan mavzuni olish (yo‘q bo‘lsa system)
    final savedTheme = _storage.getThemeMode();
    final themeMode = ThemeMode.values.firstWhere(
      (e) => e.name == savedTheme.name,
      orElse: () => ThemeMode.system,
    );

    // final notification = _storage.notification.call();
    // Yangi state emit qilish
    emit(
      state.copyWith(
        locale: locale,
        themeMode: themeMode,
        showPushNotification: false,
      ),
    );
  }

  Future<void> changeLanguage(String languageCode) async {
    await _storage.setLanguage(language: languageCode);
    final locale = Locale(languageCode);
    emit(state.copyWith(locale: locale));
    debugPrint('Language changed to: $locale');
  }

  Future<void> changeTheme(String mode) async {
    _storage.setThemeMode(
      mode: ThemeMode.values.firstWhere(
        (e) => e.name == mode,
        orElse: () => ThemeMode.system,
      ),
    );
    final themeMode = ThemeMode.values.firstWhere(
      (e) => e.name == mode,
      orElse: () => ThemeMode.system,
    );
    emit(state.copyWith(themeMode: themeMode));
  }
}
