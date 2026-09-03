import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/widgets/package_details_row.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import '../../../../../core/models/properties_package.dart';
import '../../data/models/selected_package_model.dart';

class FixedPackageCard extends StatefulWidget {
  final SelectedPackageModel package;
  final Map<String, dynamic>? jsonPackageProperties;
  final bool isInitiallyExpanded;
  final VoidCallback onTap;

  const FixedPackageCard({
    super.key,
    required this.package,
    this.jsonPackageProperties,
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

    List<Properties> propList = [];
    if (widget.jsonPackageProperties != null) {
      widget.jsonPackageProperties!.forEach((key, value) {
        if (key == "packagePriceAfterDiscount" &&
            (widget.package.finalPrice == 0.0 || widget.package.finalPrice == null)) {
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
    for (var prop in propList) {
      final String val = prop.value!;
      if (val == "null" || val == "0.0" || val == "0") continue;

      dynamicDetailsRows.add(
        PackageDetailRow(
          label: prop.key!,
          value: '',
          isHighlight: false,
          customValueWidget: Text(
            prop.type == "percentage" ? "$val%" : val,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.onSurface,
            ),
          ),
        ),
      );
    }

    final num finalPrice = widget.package.finalPrice ?? 0;
    final num beforeDiscountPrice =
        widget.package.totalPriceWithVatBeforePromotion ?? 0;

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
                          label: 'finalPrice'.tr,
                          value: '',
                          isHighlight: true,
                          customValueWidget: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                '$finalPrice ${"currency".tr}',
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: context.colors.onSurface,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              context.horizontalSpace(8),
                              if (finalPrice != beforeDiscountPrice &&
                                  beforeDiscountPrice > 0)
                                Text(
                                  '$beforeDiscountPrice ${"currency".tr}',
                                  style:
                                  context.textTheme.labelSmall?.copyWith(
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