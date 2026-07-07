import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomDatePickerService {

  static DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static DateTime? _parseDate(String? value) {
    if (value == null || value.isEmpty) return null;
    try {
      return DateFormat('M/d/yyyy h:mm:ss a', 'en_US').parseStrict(value);
    } catch (_) {
      try {
        return DateFormat('M/d/yyyy', 'en_US').parseStrict(value);
      } catch (_) {
        return null;
      }
    }
  }

  static bool _isSelectableDay({
    required DateTime day,
    required List<String> enabledDays,
    required List<String> disabledDates,
    required DateTime firstDate,
    required DateTime lastDate,
  }) {
    final currentDay = _dateOnly(day);

    if (currentDay.isBefore(firstDate)) return false;
    if (currentDay.isAfter(lastDate)) return false;

    if (enabledDays.isNotEmpty) {
      final dayName = DateFormat('EEEE', 'en_US').format(currentDay).toLowerCase();
      if (!enabledDays.contains(dayName)) return false;
    }

    if (disabledDates.isNotEmpty) {
      final formatsToCheck = [
        DateFormat('M/d/yyyy').format(currentDay),
        DateFormat('yyyy-MM-dd').format(currentDay),
      ];
      if (formatsToCheck.any((date) => disabledDates.contains(date))) {
        return false;
      }
    }

    return true;
  }

  static Future<void> show({
    required BuildContext context,
    required Function(DateTime) onDateSelected,
    String? minDate,
    String? maxDate,
    List<String>? enableDays,
    List<String>? disableDates,
  }) async {
    final firstAvailableDate = _dateOnly(_parseDate(minDate) ?? DateTime.now());
    final lastAvailableDate = _dateOnly(_parseDate(maxDate) ?? DateTime(2030));

    final enabledDays = enableDays?.map((e) => e.toLowerCase().trim()).toList() ?? [];
    final disabledDates = disableDates?.map((e) => e.trim()).toList() ?? [];

    DateTime initialDate = firstAvailableDate;

    while (initialDate.isBefore(lastAvailableDate) &&
        !_isSelectableDay(
          day: initialDate,
          enabledDays: enabledDays,
          disabledDates: disabledDates,
          firstDate: firstAvailableDate,
          lastDate: lastAvailableDate,
        )) {
      initialDate = initialDate.add(const Duration(days: 1));
    }

    if (initialDate.isAfter(lastAvailableDate)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('لا توجد تواريخ متاحة للاختيار')),
        );
      }
      return;
    }
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstAvailableDate,
      lastDate: lastAvailableDate,
      selectableDayPredicate: (day) {
        return _isSelectableDay(
          day: day,
          enabledDays: enabledDays,
          disabledDates: disabledDates,
          firstDate: firstAvailableDate,
          lastDate: lastAvailableDate,
        );
      },
    );

    if (picked != null) {
      onDateSelected(picked);
    }
  }
}