import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import '../../../../../core/widgets/custom_text_field.dart';

class CouponSection extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onApplyCoupon;
  final String? promotionDescription;

  const CouponSection({
    super.key,
    required this.controller,
    required this.onApplyCoupon,
     this.promotionDescription,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          label: LocaleKeys.hourly_service_couponLabel.tr(),
          hint: LocaleKeys.hourly_service_couponHint.tr(),
          labelStyle: context.textTheme.titleMedium?.copyWith(
            color: context.colors.onSurface,
            fontWeight: FontWeight.w500,
          ),
          controller: controller,
          alwaysFloatLabel: true,
          keyboardType: TextInputType.text,
          suffixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ElevatedButton(
              onPressed: onApplyCoupon,
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.primary,
                foregroundColor: context.colors.onPrimary,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              child: Text(
                LocaleKeys.hourly_service_applyCouponButton.tr(),
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colors.onPrimary,
                ),
              ),
            ),
          ),
        ),
        if(promotionDescription != null)
        Text(
          promotionDescription!,
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colors.onSurface,
          ),
        ),
      ],
    );
  }
}
