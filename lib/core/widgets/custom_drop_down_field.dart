import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

class CustomDropdownField<T> extends StatelessWidget {
  final String label;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? hint;

  const CustomDropdownField({
    super.key,
    required this.label,
    required this.items,
    this.value,
    this.onChanged,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items,
      onChanged: onChanged,
      icon: Icon(Icons.keyboard_arrow_down, color: context.colors.onSurface),
      style: context.textTheme.bodySmall,
      hint: hint != null
          ? Text(
              hint!,
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colors.tertiary,
              ),
            )
          : null,
      dropdownColor: context.colors.surface,
      borderRadius: BorderRadius.circular(12),
      menuMaxHeight: context.heightPct(.4),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: context.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: context.colors.onSurface),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: context.colors.onSurface),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: context.colors.onSurface, width: 1.5),
        ),
      ),
    );
  }
}
