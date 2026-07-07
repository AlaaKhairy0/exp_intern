import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import '../../../../../core/widgets/custom_date_picker.dart';

class CustomDatePickerField extends StatelessWidget {
  final String label;
  final String? selectedDate;
  final Function(DateTime) onTap;
  final String? minDate;
  final String? maxDate;
  final List<String>? enableDays;
  final List<String>? disableDates;

  const CustomDatePickerField({
    super.key,
    required this.label,
    this.selectedDate,
    required this.onTap,
    this.minDate,
    this.maxDate,
    this.enableDays,
    this.disableDates,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await CustomDatePickerService.show(
          context: context,
          minDate: minDate,
          maxDate: maxDate,
          enableDays: enableDays,
          disableDates: disableDates,
          onDateSelected: onTap,
        );
      },
      child: InputDecorator(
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedDate ??
                  LocaleKeys.hourly_service_selectDatePlaceholder.tr(),
              style: context.textTheme.labelMedium?.copyWith(
                color: selectedDate == null
                    ? context.colors.tertiary
                    : context.colors.onSurface,
              ),
            ),
            Icon(
              Icons.calendar_today_outlined,
              color: context.colors.onSurface,
              size: context.widthPct(.06),
            ),
          ],
        ),
      ),
    );
  }
}