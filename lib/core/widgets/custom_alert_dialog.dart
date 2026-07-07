import 'package:easy_localization/easy_localization.dart'; // 🟢 استيراد الباكج للترجمة
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/widgets/custom_button.dart';
import 'package:exp_intern_app/generated/locale_keys.g.dart'; // 🟢 استيراد ملف الـ Keys بتاعك
import 'package:flutter/material.dart';

class CustomAlertDialog extends StatelessWidget {
  final String note;
  final VoidCallback onConfirm;
  final String? confirmText;
  final String? cancelText;

  const CustomAlertDialog({
    super.key,
    required this.note,
    required this.onConfirm,
    this.confirmText,
    this.cancelText,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: context.colors.tertiary,
              size: context.widthPct(.2),
            ),
            context.verticalSpace(8),

            Text(
              note,
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium,
            ),
            context.verticalSpace(24),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: cancelText ?? LocaleKeys.dialog_back.tr(),
                    isOutlined: true,
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                context.horizontalSpace(12),
                Expanded(
                  child: CustomButton(
                    text: confirmText ?? LocaleKeys.dialog_next.tr(),
                    onPressed: () {
                      Navigator.pop(context);
                      onConfirm();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
