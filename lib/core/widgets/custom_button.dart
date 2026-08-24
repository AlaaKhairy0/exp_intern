import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isOutlined;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
    this.backgroundColor,
    this.textColor,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final defaultBgColor = isOutlined
        ? Colors.transparent
        : (backgroundColor ?? context.colors.primary);

    final defaultTextColor = isOutlined
        ? (textColor ?? context.colors.onSurface)
        : (textColor ?? context.colors.onPrimary);

    return SizedBox(
      width: width ?? double.infinity,
      height: context.heightPct(.06),
      child: isOutlined
          ? OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: context.colors.outline.withOpacity(.3),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: 0,
        ),
        child: Text(
          text,
          style: context.textTheme.bodyMedium?.copyWith(
            color: defaultTextColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      )
          : ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: defaultBgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: 0,
        ),
        child: Text(
          text,
          style: context.textTheme.titleMedium?.copyWith(
            color: defaultTextColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}