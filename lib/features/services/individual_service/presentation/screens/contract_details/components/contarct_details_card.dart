import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/widgets/package_details_row.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Individual_package_details.dart';
import 'package:flutter/material.dart';

import '../../../../../../../core/base/property_meta_data.dart';
import '../../../../../../../core/widgets/dynamic_property_text.dart';

class ContractDetailsCard extends StatelessWidget {
  final IndivPackageDetails? details;

  const ContractDetailsCard({
    super.key,
    this.details,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> packageMap =
        details?.packageDetails?.toJson() ?? {};

    Map<String, dynamic> propertiesJson = {};
    if (details?.packageDisplayProperties != null && details!.packageDisplayProperties!.isNotEmpty) {
      try {
        propertiesJson = jsonDecode(details!.packageDisplayProperties!);
      } catch (_) {}
    }

    List<Widget> dynamicDetailsRows = [];
    propertiesJson.forEach((key, value) {
      if (packageMap.containsKey(key) && packageMap[key] != null) {
        final metadata = PropertyMetadata.fromJson(
          value as Map<String, dynamic>,
        );

        dynamicDetailsRows.add(
          PackageDetailRow(
            label: key.tr(),
            value: '',
            isHighlight: metadata.style?.isBold ?? false,
            customValueWidget: DynamicPropertyText(
              rawValue: packageMap[key],
              metadata: metadata,
              maxLines: 3,
              defaultStyle: context.textTheme.bodyMedium?.copyWith(
                color: context.colors.primary,
                fontWeight: FontWeight.w600,
              ) ??
                  const TextStyle(),
            ),
          ),
        );
      }
    });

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