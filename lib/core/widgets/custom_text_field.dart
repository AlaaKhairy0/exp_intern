import 'package:exp_intern_app/core/theme/app_colors.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final String? hint;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final Widget? suffixIcon;
  final bool alwaysFloatLabel;
  final TextStyle? labelStyle;
  final int maxLines;

  const CustomTextField({
    super.key,
    required this.label,
    this.hint,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.controller,
    this.validator,
    this.focusNode,
    this.textInputAction,
    this.suffixIcon,
    this.alwaysFloatLabel = false,
    this.labelStyle,
    this.maxLines = 1,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: widget.controller,
        maxLines: widget.isPassword ? 1 : widget.maxLines,
        obscureText: widget.isPassword ? _obscureText : false,
        keyboardType: widget.keyboardType,
        focusNode: widget.focusNode,
        textInputAction: widget.textInputAction,
        validator: widget.validator,
        style:  context.textTheme.labelLarge,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: context.textTheme.labelSmall?.copyWith(
            color: context.colors.onSurface
          ),
          floatingLabelBehavior: widget.alwaysFloatLabel
              ? FloatingLabelBehavior.always
              : FloatingLabelBehavior.auto,
          labelText: widget.label,
          labelStyle: widget.labelStyle ?? context.textTheme.labelMedium?.copyWith(
              color: context.colors.tertiary
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide:  BorderSide(color: context.colors.primary),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide:  BorderSide(color: context.colors.primary),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide:  BorderSide(color: AppColors.error, width: 2.0),
          ),
          focusedErrorBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide:  BorderSide(color: AppColors.error, width: 2.0),
          ) ,
          errorStyle: TextStyle(color: AppColors.error),
          suffixIcon: widget.isPassword
              ? IconButton(
            icon: Icon(
              _obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            ),
            onPressed: () {
              setState(() {
                _obscureText = !_obscureText;
              });
            },
          )
              : widget.suffixIcon,
        ),
      ),
    );
  }
}