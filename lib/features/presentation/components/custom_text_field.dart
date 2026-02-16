import 'package:flexible_size/flexible_size.dart';
import 'package:flutter/material.dart';
import 'package:news_app/shared/themes/app_typography.dart';
import 'package:news_app/core/utils/decoration_helper.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.hintText,
    required this.controller,
    required this.focusNode,
  });
  final String? hintText;
  final TextEditingController controller;
  final FocusNode focusNode;
  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  void initState() {
    widget.focusNode.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = widget.focusNode.hasFocus;
    return TextField(
      focusNode: widget.focusNode,
      controller: widget.controller,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: decorationColorWithAlpha(context: context),
            width: 1.w,
          ),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        hintText: widget.hintText,
        hintStyle: context.appTypography.w600f14.copyWith(
          color: decorationColorWithAlpha(context: context, alpha: .7),
        ),
        filled: true,
        fillColor: isFocused
            ? const Color(0x0C182903)
            : decorationColorWithAlpha(context: context),
      ),
      style: context.appTypography.w600f14,
    );
  }
}
