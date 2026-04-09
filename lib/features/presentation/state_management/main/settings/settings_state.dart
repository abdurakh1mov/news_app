part of 'settings_cubit.dart';

@freezed
abstract class SettingsState with _$SettingsState {
  const factory SettingsState({
    Locale? locale,
    ThemeMode? themeMode,
    bool? showPushNotification,
  }) = _SettingsState;
}
