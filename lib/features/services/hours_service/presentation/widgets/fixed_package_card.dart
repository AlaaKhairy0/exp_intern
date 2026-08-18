import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/widgets/package_details_row.dart';
import '../../../../../core/base/property_meta_data.dart';
import '../../../../../core/widgets/dynamic_property_text.dart';
import '../../data/models/selected_package_model.dart';

class FixedPackageCard extends StatefulWidget {
  final SelectedPackageModel package;
  final String? packageProperties;
  final bool isInitiallyExpanded;
  final VoidCallback onTap;

  const FixedPackageCard({
    super.key,
    required this.package,
    this.packageProperties,
    this.isInitiallyExpanded = false,
    required this.onTap,
  });

  @override
  State<FixedPackageCard> createState() => _FixedPackageCardState();
}

class _FixedPackageCardState extends State<FixedPackageCard>
    with SingleTickerProviderStateMixin {
  late bool isExpanded;
  late final AnimationController _animationController;
  late final Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    isExpanded = widget.isInitiallyExpanded;

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );

    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.fastOutSlowIn,
    );

    if (isExpanded) {
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpand() {
    setState(() {
      isExpanded = !isExpanded;
      if (isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> packageMap = widget.package.toJson();

    Map<String, dynamic> propertiesJson = {};
    if (widget.packageProperties != null &&
        widget.packageProperties!.isNotEmpty) {
      try {
        propertiesJson = jsonDecode(widget.packageProperties!);
      } catch (_) {}
    }

    final bool hasPriceMetadata = propertiesJson.containsKey('finalPrice');
    final PropertyMetadata? priceMetadata = hasPriceMetadata
        ? PropertyMetadata.fromJson(
            propertiesJson['finalPrice'] as Map<String, dynamic>,
          )
        : null;

    String promotionDesc = '';
    if (widget.package.promotionOfferList != null) {
      final list = widget.package.promotionOfferList!;
      promotionDesc = list
          .map((offer) {
            try {
              return (offer as dynamic).promotionDescription?.toString() ?? '';
            } catch (_) {}

            return '';
          })
          .where((desc) => desc.isNotEmpty)
          .join('\n');
    }

    List<Widget> dynamicDetailsRows = [];
    propertiesJson.forEach((key, value) {
      if (key != 'finalPrice' &&
          packageMap.containsKey(key) &&
          packageMap[key] != null) {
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
              defaultStyle:
                  context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.onSurface,
                  ) ??
                  const TextStyle(),
            ),
          ),
        );
      }
    });

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.fastOutSlowIn,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isExpanded
            ? context.colors.surface
            : context.colors.tertiary.withOpacity(.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isExpanded
              ? context.colors.primary
              : context.colors.onSurface.withOpacity(.2),
          width: isExpanded ? 1.5 : 1,
        ),
      ),
      child: Column(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _toggleExpand,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.package.displayName ?? '',
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (promotionDesc.isNotEmpty) ...[
                          context.verticalSpace(10),
                          Text(
                            promotionDesc,
                            style: context.textTheme.bodySmall?.copyWith(
                              color: context.colors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.fastOutSlowIn,
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: isExpanded
                          ? context.colors.primary
                          : context.colors.onSurface.withOpacity(.4),
                      size: context.widthPct(.07),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizeTransition(
            sizeFactor: _expandAnimation,
            axisAlignment: 1.0,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onTap,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(
                      height: 1,
                      color: context.colors.onSurface.withOpacity(.1),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    child: Column(
                      children: [
                        ...dynamicDetailsRows,

                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Divider(
                            height: 1,
                            color: context.colors.onSurface.withOpacity(.05),
                          ),
                        ),

                        PackageDetailRow(
                          label: 'finalPrice'.tr(),
                          value: '',
                          isHighlight: true,
                          customValueWidget: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              if (hasPriceMetadata && priceMetadata != null)
                                DynamicPropertyText(
                                  rawValue: widget.package.finalPrice ?? 0,
                                  metadata: priceMetadata,
                                  defaultStyle:
                                      context.textTheme.bodyMedium?.copyWith(
                                        color: context.colors.onSurface,
                                        fontWeight: FontWeight.bold,
                                      ) ??
                                      const TextStyle(),
                                ),
                              context.horizontalSpace(8),
                              if (widget.package.finalPrice != widget.package.totalPriceWithVatBeforePromotion)
                                Text(
                                  '${widget.package.totalPriceWithVatBeforePromotion ?? 0} ${"currency".tr()}',
                                  style: context.textTheme.labelSmall?.copyWith(
                                    decoration: TextDecoration.lineThrough,
                                    color: context.colors.onSurface.withOpacity(
                                      .4,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
