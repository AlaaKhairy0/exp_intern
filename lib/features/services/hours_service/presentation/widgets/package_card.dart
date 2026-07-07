import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

class PackageCard extends StatelessWidget {
  final String title;
  final String visitPrice;
  final String currentPrice;
  final String oldPrice;
  final VoidCallback onAddTap;

  const PackageCard({
    super.key,
    required this.title,
    required this.visitPrice,
    required this.currentPrice,
    required this.oldPrice,
    required this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'سعر الزيارة $visitPrice ر.س',
                  style: const TextStyle(fontSize: 12, color: Colors.black87),
                ),
              ),
              const SizedBox(height: 12),
              // عرض الأسعار الحالي والمشطوب
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [

                  Text(
                    '$currentPrice ريال',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 10),

                  Text(
                    '$oldPrice ريال',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}