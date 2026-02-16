import 'package:flexible_size/flexible_size.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/extentions/padding_extension.dart';
import 'package:news_app/shared/themes/app_typography.dart';

class CustomInkwell extends StatelessWidget {
  const CustomInkwell({
    super.key,
    this.child,
    this.text,
    this.onTap,
    this.alignment,
  });
  final Widget? child;
  final String? text;
  final void Function()? onTap;
  final Alignment? alignment;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment ?? Alignment.center,
      child: IntrinsicWidth(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(8),
            splashColor: Colors.grey.withValues(alpha: 0.3),
            highlightColor: Colors.grey.withValues(alpha: 0.1),
            child: Center(
              child: (text != null)
                  ? Text(text!, style: context.appTypography.w700f16)
                  : child,
            ).paddingOnly(left: 8.w, right: 8.w, top: 4.h, bottom: 4.h),
          ),
        ),
      ),
    );
  }
}
