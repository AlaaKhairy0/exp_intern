import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/available_day_with_date_model.dart';
import 'package:flutter/material.dart';

class PreferredDaysSection extends StatelessWidget {
  final List<AvailableDayWithDateModel> availableDays;
  final List<String> selectedDays;
  final ValueChanged<String> onDaySelected;

  const PreferredDaysSection({
    super.key,
    required this.availableDays,
    required this.selectedDays,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(top: 24, left: 16, right: 16, bottom: 16),
          decoration: BoxDecoration(
            border: Border.all(color: context.colors.tertiary, width: 1.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: availableDays.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: availableDays.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.5,
            ),
            itemBuilder: (context, index) {
              final dayModel = availableDays[index];
              final dayName = dayModel.dayName ?? '';
              final dayDate = dayModel.date ?? '';

              // 👈 التعديل السحري: بنشوف لو الـ List الحالية جواها تاريخ اليوم ده ولا لأ
              final isSelected = selectedDays.contains(dayDate);

              return InkWell(
                onTap: () {
                  // 👈 بنباصي التاريخ اللي اتداس عليه والـ Screen هتعمل الـ Validation بتاع الـ Limit
                  onDaySelected(dayDate);
                },
                borderRadius: BorderRadius.circular(8),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? context.colors.primary : context.colors.tertiary.withOpacity(.4),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // 1. اسم اليوم (Tuesday, Wednesday...)
                      Text(
                        dayName,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isSelected ? context.colors.onPrimary : context.colors.onSurface,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      // 2. التاريخ (30/06/2026)
                      Text(
                        dayDate,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: isSelected ? context.colors.onPrimary.withOpacity(0.8) : context.colors.tertiary,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Positioned(
          top: -10,
          right: 16,
          child: Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              'الأيام المفضلة',
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}