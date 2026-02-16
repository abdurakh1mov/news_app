import 'package:flutter/material.dart';
import 'package:flexible_size/flexible_size.dart';

/// AppTypography – ilova bo‘ylab ishlatiladigan barcha TextStyle’lar uchun ThemeExtension.
/// Light va Dark mode uchun mos keladi va oson copyWith bilan yangilanishi mumkin.
class AppTypography extends ThemeExtension<AppTypography> {
  const AppTypography({
    required this.w900f16,
    required this.w800f24,
    required this.w700f24,
    required this.w700f20,
    required this.w700f18,
    required this.w700f16,
    required this.w700f14,
    required this.w600f18,
    required this.w600f16,
    required this.w600f14,
    required this.w600f12,
    required this.w500f16,
    required this.w500f14,
    required this.w400f14,
    required this.w300f14,
  });

  /// Barcha textStyle’lar
  final TextStyle w900f16;
  final TextStyle w800f24;
  final TextStyle w700f24;
  final TextStyle w700f20;
  final TextStyle w700f18;
  final TextStyle w700f16;
  final TextStyle w700f14;
  final TextStyle w600f18;
  final TextStyle w600f16;
  final TextStyle w600f14;
  final TextStyle w600f12;
  final TextStyle w500f16;
  final TextStyle w500f14;
  final TextStyle w400f14;
  final TextStyle w300f14;

  /// Font oilasi
  static const _fontFamily = 'Manrope';

  /// Ranglar
  static const Color _lightColor = Color(0xff1C1D20);
  static const Color _darkColor = Color(0xffEBEAEF);

  /// Light theme TextStyle’lari
  static final AppTypography light = AppTypography(
    w900f16: TextStyle(
      fontWeight: FontWeight.w900,
      fontFamily: _fontFamily,
      fontSize: 16.o,
      color: _lightColor,
    ),
    w800f24: TextStyle(
      fontWeight: FontWeight.w800,
      fontFamily: _fontFamily,
      fontSize: 24.o,
      color: _lightColor,
    ),
    w700f24: TextStyle(
      fontWeight: FontWeight.w700,
      fontFamily: _fontFamily,
      fontSize: 24.o,
      color: _lightColor,
    ),
    w700f20: TextStyle(
      fontWeight: FontWeight.w700,
      fontFamily: _fontFamily,
      fontSize: 20.o,
      color: _lightColor,
    ),
    w700f18: TextStyle(
      fontWeight: FontWeight.w700,
      fontFamily: _fontFamily,
      fontSize: 18.o,
      color: _lightColor,
    ),
    w700f16: TextStyle(
      fontWeight: FontWeight.w700,
      fontFamily: _fontFamily,
      fontSize: 16.o,
      color: _lightColor,
    ),
    w700f14: TextStyle(
      fontWeight: FontWeight.w700,
      fontFamily: _fontFamily,
      fontSize: 14.o,
      color: _lightColor,
    ),
    w600f18: TextStyle(
      fontWeight: FontWeight.w600,
      fontFamily: _fontFamily,
      fontSize: 18.o,
      color: _lightColor,
    ),
    w600f16: TextStyle(
      fontWeight: FontWeight.w600,
      fontFamily: _fontFamily,
      fontSize: 16.o,
      color: _lightColor,
    ),
    w600f14: TextStyle(
      fontWeight: FontWeight.w600,
      fontFamily: _fontFamily,
      fontSize: 14.o,
      color: _lightColor,
    ),
    w600f12: TextStyle(
      fontWeight: FontWeight.w600,
      fontFamily: _fontFamily,
      fontSize: 12.o,
      color: _lightColor,
    ),
    w500f16: TextStyle(
      fontWeight: FontWeight.w500,
      fontFamily: _fontFamily,
      fontSize: 16.o,
      color: _lightColor,
    ),
    w500f14: TextStyle(
      fontWeight: FontWeight.w500,
      fontFamily: _fontFamily,
      fontSize: 14.o,
      color: _lightColor,
    ),
    w400f14: TextStyle(
      fontWeight: FontWeight.w400,
      fontFamily: _fontFamily,
      fontSize: 14.o,
      color: _lightColor,
    ),
    w300f14: TextStyle(
      fontWeight: FontWeight.w300,
      fontFamily: _fontFamily,
      fontSize: 14.o,
      color: _lightColor,
    ),
  );

  /// Dark theme TextStyle’lari
  static final AppTypography dark = light.copyWith(
    w900f16: light.w900f16.copyWith(color: _darkColor),
    w800f24: light.w800f24.copyWith(color: _darkColor),
    w700f24: light.w700f24.copyWith(color: _darkColor),
    w700f20: light.w700f20.copyWith(color: _darkColor),
    w700f18: light.w700f18.copyWith(color: _darkColor),
    w700f16: light.w700f16.copyWith(color: _darkColor),
    w700f14: light.w700f14.copyWith(color: _darkColor),
    w600f18: light.w600f18.copyWith(color: _darkColor),
    w600f16: light.w600f16.copyWith(color: _darkColor),
    w600f14: light.w600f14.copyWith(color: _darkColor),
    w600f12: light.w600f12.copyWith(color: _darkColor),
    w500f16: light.w500f16.copyWith(color: _darkColor),
    w500f14: light.w500f14.copyWith(color: _darkColor),
    w400f14: light.w400f14.copyWith(color: _darkColor),
    w300f14: light.w300f14.copyWith(color: _darkColor),
  );

  /// CopyWith yordamida TextStyle’larni yangilash mumkin
  @override
  AppTypography copyWith({
    TextStyle? w900f16,
    TextStyle? w800f24,
    TextStyle? w700f24,
    TextStyle? w700f20,
    TextStyle? w700f18,
    TextStyle? w700f16,
    TextStyle? w700f14,
    TextStyle? w600f18,
    TextStyle? w600f16,
    TextStyle? w600f14,
    TextStyle? w600f12,
    TextStyle? w500f16,
    TextStyle? w500f14,
    TextStyle? w400f14,
    TextStyle? w300f14,
  }) => AppTypography(
    w900f16: w900f16 ?? this.w900f16,
    w800f24: w800f24 ?? this.w800f24,
    w700f24: w700f24 ?? this.w700f24,
    w700f20: w700f20 ?? this.w700f20,
    w700f18: w700f18 ?? this.w700f18,
    w700f16: w700f16 ?? this.w700f16,
    w700f14: w700f14 ?? this.w700f14,
    w600f18: w600f18 ?? this.w600f18,
    w600f16: w600f16 ?? this.w600f16,
    w600f14: w600f14 ?? this.w600f14,
    w600f12: w600f12 ?? this.w600f12,
    w500f16: w500f16 ?? this.w500f16,
    w500f14: w500f14 ?? this.w500f14,
    w400f14: w400f14 ?? this.w400f14,
    w300f14: w300f14 ?? this.w300f14,
  );

  /// Lerp animatsiyalari (ThemeExtension talab qiladi, lekin biz constant saqlaymiz)
  @override
  ThemeExtension<AppTypography> lerp(
    ThemeExtension<AppTypography>? other,
    double t,
  ) {
    if (other is! AppTypography) return this;
    return this;
  }
}

/// BuildContext extension – oson chaqirish uchun
extension AppTypographyX on BuildContext {
  AppTypography get appTypography => Theme.of(this).extension<AppTypography>()!;
}
