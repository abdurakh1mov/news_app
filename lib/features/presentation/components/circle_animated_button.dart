import 'package:flexible_size/flexible_size.dart';
import 'package:flutter/material.dart';
import 'package:news_app/shared/themes/app_colors.dart';
import 'package:news_app/features/presentation/components/animated_button_effect.dart';

class CircleAnimatedButton extends StatelessWidget {
  const CircleAnimatedButton({
    super.key,
    required this.child,
    required this.onTap,
  });
  final Widget child;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return AnimatedButtonEffect(
      onTap: onTap ?? () {},
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.appColors.white,
        ),
        child: child,
      ),
    );
  }
}
