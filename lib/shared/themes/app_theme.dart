import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:news_app/shared/themes/app_colors.dart';
import 'package:news_app/shared/themes/app_typography.dart';

/// Global App Theme konfiguratsiyasi
/// Light va Dark ThemeData ni generatsiya qiladi.
@immutable
final class AppTheme {
  const AppTheme({required this.mode});

  /// Joriy theme mode
  final ThemeMode mode;

  /// Dark Theme konfiguratsiyasi
  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'Manrope',
    visualDensity: VisualDensity.adaptivePlatformDensity,
    scaffoldBackgroundColor: AppColors.dark.black,
    primaryColor: AppColors.dark.primary,
    extensions: <ThemeExtension<dynamic>>[AppTypography.dark, AppColors.dark],
  );

  /// Light Theme konfiguratsiyasi
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'Manrope',
    visualDensity: VisualDensity.adaptivePlatformDensity,
    scaffoldBackgroundColor: AppColors.light.white,
    primaryColor: AppColors.light.primary,
    extensions: <ThemeExtension<dynamic>>[AppTypography.light, AppColors.light],
  );

  /// Foydalanuvchiga ko‘rinadigan theme hisoblab beradi
  ThemeData computeTheme() {
    switch (mode) {
      case ThemeMode.dark:
        return dark;
      case ThemeMode.light:
        return light;
      case ThemeMode.system:
        final brightness = PlatformDispatcher.instance.platformBrightness;
        return brightness == Brightness.dark ? dark : light;
    }
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AppTheme &&
            runtimeType == other.runtimeType &&
            mode == other.mode;
  }

  @override
  int get hashCode => mode.hashCode;
}
