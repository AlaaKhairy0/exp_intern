import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

customAlertChild({
  required BuildContext context,
  required Widget child,
  String? title,
  double? borderRadius,
  double? titleSize,
  VoidCallback? onPopScope,
  bool barrierDismissible = true,
  bool willPopScope = true,
}) async {
  return await showDialog(
    barrierDismissible: barrierDismissible,
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return WillPopScope(
            onWillPop: () async {
              if (onPopScope != null) onPopScope();
              return willPopScope;
            },
            child: SimpleDialog(
              insetPadding: EdgeInsets.all(20),
              contentPadding: EdgeInsets.all(16),

              title: title != null
                  ? Center(
                      child: Text(
                        title,
                        style: context.theme.textTheme.titleMedium?.copyWith(
                          color: context.colors.primary,
                          fontSize: titleSize ?? 16,
                        ),
                      ),
                    )
                  : null,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(borderRadius ?? 18),
                ),
              ),
              children: [child],
            ),
          );
        },
      );
    },
  );
}
