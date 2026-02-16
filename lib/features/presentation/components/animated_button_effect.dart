import 'package:flutter/material.dart';

// ignore: must_be_immutable
class AnimatedButtonEffect extends StatefulWidget {
  AnimatedButtonEffect({
    super.key,
    this.disabled = false,
    required this.onTap,
    this.isGrey = false,
    this.isLoading = false,
    required this.child,
    this.isPositioned = false,
  });
  final bool disabled;
  final Function onTap;
  final bool isGrey;
  final bool isLoading;
  final bool isPositioned;
  Widget child;

  @override
  State<AnimatedButtonEffect> createState() => _AnimatedButtonEffectState();
}

class _AnimatedButtonEffectState extends State<AnimatedButtonEffect>
    with TickerProviderStateMixin {
  AnimationController? _controllerA;

  var squareScaleA = 0.95;

  @override
  void initState() {
    _controllerA = AnimationController(
      vsync: this,
      lowerBound: 0.95,
      upperBound: 1.0,
      duration: const Duration(milliseconds: 80),
    );
    _controllerA!.addListener(() {
      setState(() {
        squareScaleA = _controllerA!.value;
      });
    });

    _controllerA!.forward(from: 0.0);
    super.initState();
  }

  @override
  void dispose() {
    _controllerA!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: widget.isPositioned
          ? HitTestBehavior.translucent
          : HitTestBehavior.deferToChild,
      onTap: () {
        if (!widget.disabled) {
          final FocusScopeNode currentFocus = FocusScope.of(context);
          if (!currentFocus.hasPrimaryFocus) {
            currentFocus.unfocus();
          }
          widget.onTap();
        }
      },
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (_) {
          if (!widget.disabled) {
            _controllerA!.reverse();
          }
        },
        onPointerUp: (_) {
          if (!widget.disabled) {
            _controllerA!.forward(from: 1.0);
          }
        },
        child: Transform.scale(scale: squareScaleA, child: widget.child),
      ),
    );
  }
}
