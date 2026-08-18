import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class AddressCard extends StatelessWidget {
  final String address;
  final bool isSelected;
  final bool isAvailable;
  final String? availabilityMessage;
  final VoidCallback onTap;

  const AddressCard({
    super.key,
    required this.address,
    this.isSelected = false,
    this.isAvailable = true,
    required this.onTap,
    this.availabilityMessage,
  });

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = isAvailable
        ? context.colors.surface
        : context.colors.tertiary.withOpacity(.1);

    final Color borderColor = isSelected
        ? context.colors.onSurface
        : context.colors.tertiary;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: isAvailable
            ? Border.all(color: borderColor, width: isSelected ? 1.5 : 1)
            : null,
      ),
      child: InkWell(
        onTap:
        // isAvailable ?
        onTap
            // : null
        ,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        address,
                        textAlign: TextAlign.start,
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: (isSelected && isAvailable)
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                      ),
                      if (!isAvailable) ...[
                        context.verticalSpace(8),
                        Text(
                          availabilityMessage ??
                              'لا يمكن خدمتكم في هذا العنوان',
                          style: context.textTheme.labelMedium?.copyWith(
                            color: AppColors.error,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              if (isAvailable)
                Container(
                width: context.widthPct(.06),
                height: context.widthPct(.06),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? context.colors.onSurface
                        : context.colors.tertiary,
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? FittedBox(
                        child: Center(
                          child: Icon(
                            Icons.check,
                            color: borderColor,
                          ),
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
