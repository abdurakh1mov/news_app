import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    // Main
    required this.primary,
    required this.background,

    // Button
    required this.highlight,
    required this.splash,

    // Surface
    required this.surfaceSecondary,
    required this.surfaceTertiary,

    // Icon
    required this.iconPrimary,
    required this.iconSecondary,

    // Text
    required this.textPrimary,
    required this.textInverse,
    required this.textDisabled,
    required this.textMuted,

    // Basic colors
    required this.white,
    required this.blue,
    required this.red,
    required this.green,
    required this.orange,
    required this.yellow,
    required this.black,
    required this.grey,

    // Effects
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.boxShadow,
    required this.toastBackground,
    required this.barrier,

    // Loader
    required this.loaderPrimary,
  });

  // Main
  final Color primary;
  final Color background;

  // Button
  final Color highlight;
  final Color splash;

  // Surface
  final Color surfaceSecondary;
  final Color surfaceTertiary;

  // Icon
  final Color iconPrimary;
  final Color iconSecondary;

  // Text
  final Color textPrimary;
  final Color textInverse;
  final Color textDisabled;
  final Color textMuted;

  // Basic colors
  final Color white;
  final Color blue;
  final Color red;
  final Color green;
  final Color orange;
  final Color yellow;
  final Color black;
  final Color grey;

  // Effects
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color boxShadow;
  final Color toastBackground;
  final Color barrier;

  // Loader
  final Color loaderPrimary;

  /// Light theme
  static const light = AppColors(
    primary: Color(0xff4066F6),
    background: Color(0xffffffff),
    highlight: Color(0x0A000000),
    splash: Color(0x0F000000),
    surfaceSecondary: Color(0xffF7F7F7),
    surfaceTertiary: Color(0xffEDEDED),
    iconPrimary: Color(0xff1C1D20),
    iconSecondary: Color(0xff727885),
    textPrimary: Color(0xff1C1D20),
    textInverse: Color(0xff999999),
    textDisabled: Color(0xffE0E0E0),
    textMuted: Color(0xff7B7B7B),
    white: Color(0xffffffff),
    blue: Color(0xff608BFA),
    red: Color(0xffDD2E20),
    green: Color(0xff61D489),
    orange: Color(0xffF5B959),
    yellow: Color(0xFFF09536),
    shimmerBase: Color(0xFFE8E8E8),
    shimmerHighlight: Color(0xFFF5F5F5),
    boxShadow: Color(0x26000000),
    black: Color(0xff171717),
    grey: Color(0xffADADAD),
    toastBackground: Color(0xff000000),
    barrier: Color(0x66000000),
    loaderPrimary: Color(0xff000000),
  );

  /// Dark theme
  static const dark = AppColors(
    primary: Color(0xff4066F6),
    background: Color(0xff171717),
    highlight: Color(0x0FFFFFFF),
    splash: Color(0x14FFFFFF),
    surfaceSecondary: Color(0xff282828),
    surfaceTertiary: Color(0xff363636),
    iconPrimary: Color(0xffffffff),
    iconSecondary: Color(0xff888888),
    textPrimary: Color(0xffEBEAEF),
    textInverse: Color(0xff6D6D6D),
    textDisabled: Color(0xff454545),
    textMuted: Color(0xffB0B0B0),
    white: Color(0xffffffff),
    blue: Color(0xff608BFA),
    red: Color(0xffDD2E20),
    green: Color(0xff61D489),
    orange: Color(0xffF5B959),
    yellow: Color(0xFFF09536),
    shimmerBase: Color(0xFF2A2A2A),
    shimmerHighlight: Color(0xFF3C3C3C),
    boxShadow: Color(0x80000000),
    black: Color(0xff171717),
    grey: Color(0xffADADAD),
    toastBackground: Color(0xFF121212),
    barrier: Color(0xB3000000),
    loaderPrimary: Color(0xffffffff),
  );

  @override
  AppColors copyWith({
    Color? primary,
    Color? background,
    Color? highlight,
    Color? splash,
    Color? surfaceSecondary,
    Color? surfaceTertiary,
    Color? iconPrimary,
    Color? iconSecondary,
    Color? textPrimary,
    Color? textInverse,
    Color? textDisabled,
    Color? textMuted,
    Color? white,
    Color? blue,
    Color? red,
    Color? green,
    Color? orange,
    Color? yellow,
    Color? black,
    Color? grey,
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? boxShadow,
    Color? toastBackground,
    Color? barrier,
    Color? loaderPrimary,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      background: background ?? this.background,
      highlight: highlight ?? this.highlight,
      splash: splash ?? this.splash,
      surfaceSecondary: surfaceSecondary ?? this.surfaceSecondary,
      surfaceTertiary: surfaceTertiary ?? this.surfaceTertiary,
      iconPrimary: iconPrimary ?? this.iconPrimary,
      iconSecondary: iconSecondary ?? this.iconSecondary,
      textPrimary: textPrimary ?? this.textPrimary,
      textInverse: textInverse ?? this.textInverse,
      textDisabled: textDisabled ?? this.textDisabled,
      textMuted: textMuted ?? this.textMuted,
      white: white ?? this.white,
      blue: blue ?? this.blue,
      red: red ?? this.red,
      green: green ?? this.green,
      orange: orange ?? this.orange,
      yellow: yellow ?? this.yellow,
      black: black ?? this.black,
      grey: grey ?? this.grey,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      boxShadow: boxShadow ?? this.boxShadow,
      toastBackground: toastBackground ?? this.toastBackground,
      barrier: barrier ?? this.barrier,
      loaderPrimary: loaderPrimary ?? this.loaderPrimary,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      background: Color.lerp(background, other.background, t)!,
      highlight: Color.lerp(highlight, other.highlight, t)!,
      splash: Color.lerp(splash, other.splash, t)!,
      surfaceSecondary: Color.lerp(
        surfaceSecondary,
        other.surfaceSecondary,
        t,
      )!,
      surfaceTertiary: Color.lerp(surfaceTertiary, other.surfaceTertiary, t)!,
      iconPrimary: Color.lerp(iconPrimary, other.iconPrimary, t)!,
      iconSecondary: Color.lerp(iconSecondary, other.iconSecondary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textInverse: Color.lerp(textInverse, other.textInverse, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      white: Color.lerp(white, other.white, t)!,
      blue: Color.lerp(blue, other.blue, t)!,
      red: Color.lerp(red, other.red, t)!,
      green: Color.lerp(green, other.green, t)!,
      orange: Color.lerp(orange, other.orange, t)!,
      yellow: Color.lerp(yellow, other.yellow, t)!,
      black: Color.lerp(black, other.black, t)!,
      grey: Color.lerp(grey, other.grey, t)!,
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t)!,
      shimmerHighlight: Color.lerp(
        shimmerHighlight,
        other.shimmerHighlight,
        t,
      )!,
      boxShadow: Color.lerp(boxShadow, other.boxShadow, t)!,
      toastBackground: Color.lerp(toastBackground, other.toastBackground, t)!,
      barrier: Color.lerp(barrier, other.barrier, t)!,
      loaderPrimary: Color.lerp(loaderPrimary, other.loaderPrimary, t)!,
    );
  }
}

/// BuildContext extension – oson chaqirish uchun
extension BuildContextX on BuildContext {
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}
