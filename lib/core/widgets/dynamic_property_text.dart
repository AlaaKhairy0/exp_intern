import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/base/property_meta_data.dart';

class DynamicPropertyText extends StatelessWidget {
  final dynamic rawValue;
  final PropertyMetadata metadata;
  final TextStyle defaultStyle;
  final int maxLines;
  final TextOverflow overflow;

  const DynamicPropertyText({
    super.key,
    required this.rawValue,
    required this.metadata,
    required this.defaultStyle,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context) {
    String displayString = rawValue.toString();

    // 1. معالجة العملة والتقريب
    if (metadata.type == 'currency' && rawValue is num) {
      if (metadata.round != null) {
        displayString = '${rawValue.toStringAsFixed(metadata.round!)} ${"currency".tr()}';
      } else {
        displayString = '$rawValue ${"currency".tr()}';
      }
    }

    // 2. تطبيق الستيلات ديناميكياً
    TextStyle finalStyle = defaultStyle;
    if (metadata.style != null) {
      finalStyle = finalStyle.copyWith(
        fontWeight: metadata.style!.isBold ? FontWeight.bold : FontWeight.normal,
        decoration: metadata.style!.isStrike ? TextDecoration.lineThrough : TextDecoration.none,
        color: metadata.style!.color ?? finalStyle.color,
      );
    } else {
      finalStyle = finalStyle.copyWith(decoration: TextDecoration.none);
    }

    return Text(
      displayString,
      style: finalStyle,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}