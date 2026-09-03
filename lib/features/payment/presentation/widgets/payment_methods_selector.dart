import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';
import '../../data/models/payment_model.dart';

class PaymentMethodsSelector extends StatelessWidget {
  final List<PaymentMethod> paymentMethods;
  final String? title;
  final int selectedIndex;
  final Function(int) onMethodSelected;

  const PaymentMethodsSelector({
    super.key,
    required this.paymentMethods,
    this.title,
    required this.selectedIndex,
    required this.onMethodSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.colors.tertiary.withOpacity(.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.colors.onSurface.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title ?? 'وسيلة الدفع', style: context.textTheme.titleSmall),
          const SizedBox(width: 16),

          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 8.0,
                children: List.generate(paymentMethods.length, (index) {
                  final method = paymentMethods[index];
                  final bool isSelected = selectedIndex == index;
                  return GestureDetector(
                    onTap: ()=> onMethodSelected(index),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: context.colors.surface,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected
                              ? context.colors.onSurface
                              : Colors.transparent,
                          width: isSelected ? 2 : 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Image.network(
                        method.imageUrl ?? '',
                        height: 24,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Text(
                            method.brandName ?? '',
                            style: context.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        },
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
