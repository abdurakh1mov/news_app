library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// [Screen] — har bir sahifa uchun yagona, moslashuvchan layout.
///
/// - Status bar va navigation bar ranglarini avtomatik sozlaydi.
/// - Light/Dark theme’ga moslashadi.
/// - TopBar, BottomBar, FAB, va SafeArea ni boshqaradi.
/// - Kodni yagona joyda markazlashtiradi.
///
/// Example:
/// ```dart
/// return Screen(
///   topBar: MyCustomAppBar(),
///   body: Center(child: Text('Hello')),
///   backgroundColor: Theme.of(context).scaffoldBackgroundColor,
/// );
/// ```
class Screen extends StatelessWidget {
  const Screen({
    super.key,
    required this.body,
    this.topBar,
    this.backgroundColor,
    this.childPadding,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.resizeToAvoidBottomInset,
    this.extendBodyBehindAppBar = false,
    this.safeArea = true,
  });

  /// Sahifa asosiy kontenti
  final Widget body;

  /// Optional yuqori panel (AppBar o‘rnida)
  final Widget? topBar;

  /// Sahifaning orqa fon rangi
  final Color? backgroundColor;

  /// Kontent uchun padding
  final EdgeInsetsGeometry? childPadding;

  /// Pastki navigatsiya yoki toolbar
  final Widget? bottomNavigationBar;

  /// Optional FloatingActionButton
  final Widget? floatingActionButton;

  /// Klaviatura ochilganda body qisqarishi kerakmi
  final bool? resizeToAvoidBottomInset;

  /// Body AppBar ortida davom etsinmi
  final bool extendBodyBehindAppBar;

  /// SafeArea qo‘llash yoki yo‘q
  final bool safeArea;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color baseColor = backgroundColor ?? theme.scaffoldBackgroundColor;

    // System UI sozlamalari (status & navigation bar)
    final SystemUiOverlayStyle overlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      // AppBar ortidan ko‘rinadi
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: baseColor,
      systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
    );

    // Body content (TopBar + Main Body)
    Widget content = Column(
      children: [
        if (topBar != null) topBar!,
        Expanded(
          child: Padding(
            padding: childPadding ?? EdgeInsets.zero,
            child: body,
          ),
        ),
      ],
    );

    if (safeArea) {
      content = SafeArea(child: content);
    }

    // AnnotatedRegion bilan status bar style ni to‘g‘rilaymiz
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: baseColor,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        extendBodyBehindAppBar: extendBodyBehindAppBar,
        floatingActionButton: floatingActionButton,
        bottomNavigationBar: bottomNavigationBar,
        body: content,
      ),
    );
  }
}
