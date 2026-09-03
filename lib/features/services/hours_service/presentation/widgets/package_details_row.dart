import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;

class PackageDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isHighlight;
  final Widget? customValueWidget;

  const PackageDetailRow({
    super.key,
    required this.label,
    required this.value,
    this.isHighlight = false,
    this.customValueWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(3),
          1: FlexColumnWidth(6),
        },
        defaultVerticalAlignment: TableCellVerticalAlignment.top,
        children: [
          TableRow(
            children: [
              Text(
                '${label.tr}:  ',
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colors.onSurface.withOpacity(.55),
                ),
              ),

              customValueWidget ??
                  Text(
                    value,
                    style: context.textTheme.bodySmall?.copyWith(
                      fontWeight: isHighlight ? FontWeight.w800 : FontWeight.bold,
                      color: isHighlight ? context.colors.secondary : context.colors.onSurface,
                    ),
                    maxLines: 3,
                    softWrap: true,
                  ),
            ],
          ),
        ],
      ),
    );
  }
}