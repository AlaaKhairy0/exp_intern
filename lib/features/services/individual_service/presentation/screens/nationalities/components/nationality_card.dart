import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../../../../core/utility/app_theme.dart';

class NationalityCard extends StatelessWidget {
  final Item nationality;
  final bool isSelected;
  final VoidCallback onTap;

  const NationalityCard({
    super.key,
    required this.nationality,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = AppColors.white;
    final Color borderColor = isSelected
        ? AppColors.mainColor
        : AppColors.grey;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: isSelected ? 1.5 : 1),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  nationality.value ?? '',
                  textAlign: TextAlign.right,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
              ),
              context.horizontalSpace(12),
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.mainColor
                        : AppColors.grey,
                    width: 1.5,
                  ),
                ),
                child: isSelected
                    ? Center(
                  child: Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: context.colors.onSurface,
                  ),
                )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}