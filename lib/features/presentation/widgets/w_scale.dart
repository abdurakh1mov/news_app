// import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WScaleAnimation extends StatefulWidget {
  const WScaleAnimation({
    required this.child,
    required this.onTap,
    this.eventName,
    super.key,
    this.id = 1,
    this.eventParams,
    this.isDisabled = false,
    this.duration = const Duration(milliseconds: 150),
    this.scaleValue = 0.95,
    this.onDoubleTap,
    this.isPressed,
  }) : assert(
         scaleValue <= 1 && scaleValue >= 0,
         'Range error: Range should be between [0,1]',
       );
  final int id;
  final Widget child;
  final VoidCallback onTap;
  final Duration duration;
  final double scaleValue;
  final bool isDisabled;
  final String? eventName;
  final Map<String, dynamic>? eventParams;
  final VoidCallback? onDoubleTap;
  final void Function(bool)? isPressed;

  @override
  State<WScaleAnimation> createState() => _WScaleAnimationState();
}

class _WScaleAnimationState extends State<WScaleAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _scaleAnimation = Tween<double>(
      begin: 1,
      end: widget.scaleValue,
    ).animate(CurvedAnimation(curve: Curves.decelerate, parent: _controller));
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onDoubleTap: widget.onDoubleTap,
    onTap: () async {
      if (!widget.isDisabled) {
        widget.onTap();
        // if (widget.eventName != null) {
        // await FirebaseAnalytics.instance.logEvent(
        //   name: widget.eventName!,
        //   parameters: widget.eventParams,
        // );
        // }
      }
    },
    onPanDown: (details) {
      if (!widget.isDisabled) {
        _controller.forward();
        widget.isPressed?.call(true);
      }
    },
    onPanCancel: () {
      if (!widget.isDisabled) {
        _controller.reverse();
        widget.isPressed?.call(false);
      }
    },
    onPanEnd: (details) {
      if (!widget.isDisabled) {
        _controller.reverse();
        widget.isPressed?.call(false);
      }
    },
    child: ScaleTransition(scale: _scaleAnimation, child: widget.child),
  );
}
