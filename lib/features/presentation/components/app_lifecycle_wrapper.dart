import 'package:flutter/material.dart';

/// Ilova hayotiy siklini kuzatuvchi `wrapper` widget.
/// Turli lifecycle holatlarda mos callback funksiyalarni chaqiradi.
class AppLifecycleWrapper extends StatefulWidget {
  const AppLifecycleWrapper({
    super.key,
    required this.child,
    this.onResumed,
    this.onPaused,
    this.onInactive,
    this.onInit,
  });

  final Widget child;

  /// Ilova qayta fokusga qaytganda (foydalanuvchiga ko‘rinadigan holat).
  final VoidCallback? onResumed;

  /// Ilova fon rejimiga o‘tganda (lekin to‘liq yopilmagan bo‘lsa).
  final VoidCallback? onPaused;

  /// Ilova faol bo‘lmagan holatga o‘tganda
  /// (masalan, ustida dialog yoki bildirishnoma paydo bo‘lsa).
  final VoidCallback? onInactive;

  /// Widget birinchi marta ishga tushganda chaqiriladi.
  final VoidCallback? onInit;

  @override
  State<AppLifecycleWrapper> createState() => _AppLifecycleWrapperState();
}

class _AppLifecycleWrapperState extends State<AppLifecycleWrapper> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.onInit?.call();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        widget.onResumed?.call();
        break;
      case AppLifecycleState.paused:
        widget.onPaused?.call();
        break;
      case AppLifecycleState.inactive:
        widget.onInactive?.call();
        break;
      case AppLifecycleState.hidden:
        // Ilova ekrandan yashirilgan holat (faqat baʼzi platformalarda qo‘llab-quvvatlanadi).
        break;
      case AppLifecycleState.detached:
        // Ilova to‘liq o‘chirilishidan oldingi holat.
        break;
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
