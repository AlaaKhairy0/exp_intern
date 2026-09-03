import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/widgets/package_details_row.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Individual_package_details.dart';
import 'package:flutter/material.dart';

import '../../../../../../../core/models/properties_package.dart';

class ContractDetailsCard extends StatelessWidget {
  final IndivPackageDetails? details;
  final Map<String, dynamic>? jsonPackageProperties;

  const ContractDetailsCard({
    super.key,
    this.details,
    this.jsonPackageProperties,
  });

  @override
  Widget build(BuildContext context) {
    final packageData = details?.packageDetails;
    final Map<String, dynamic> packageMap = packageData?.toJson() ?? {};

    final propertiesToUse = jsonPackageProperties ?? details?.parsedPackageProperties;

    List<Properties> propList = [];
    if (propertiesToUse != null) {
      propertiesToUse.forEach((key, value) {
        if (key == "packagePriceAfterDiscount" &&
            (packageData?.discount == 0.0 || packageData?.discount == null)) {
          // Skip
        } else if (packageMap.containsKey(key) && packageMap[key] != null) {
          propList.add(
            Properties(
              key: key,
              value: packageMap[key].toString(),
              type: value['type']?.toString() ?? '',
            ),
          );
        }
      });
    }

    List<Widget> dynamicDetailsRows = [];
    for (var prop in propList) {
      final String val = prop.value!;

      // تجنب طباعة القيم الخالية أو الصفريّة
      if (val == "null" || val == "0" || val == "0.0") continue;

      dynamicDetailsRows.add(
        PackageDetailRow(
          label: prop.key!, // يمكنك استخدام AppPricingWords لترجمة المفاتيح
          value: '',
          isHighlight: false,
          customValueWidget: Text(
            prop.type == "percentage" ? "$val%" : val,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.colors.onSurface.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Header Label
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            decoration: BoxDecoration(
              color: context.colors.onSurface.withOpacity(0.08),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Text(
              'تفاصيل التعاقد',
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: context.colors.onSurface,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: dynamicDetailsRows,
            ),
          ),
        ],
      ),
    );
  }
}