import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/widgets/request_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart' hide ContextExtensionss;

customAlertMessage({
  required String? txt,
  required String alertType,
  bool isBarrierDismissible = false,
  Function? onClick,
}) async {
  return await showDialog(
    barrierDismissible: isBarrierDismissible,
    context: Get.context!,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return SimpleDialog(
            insetPadding: EdgeInsets.all(20),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15)),
            ),
            contentPadding: const EdgeInsets.all(0),
            title: Text(
              alertType,
              style: context.textTheme.titleMedium?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: context.colors.onSurface,
              ),
            ),
            children: [
              Stack(
                // overflow: Overflow.visible,
                alignment: AlignmentDirectional.bottomCenter,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 32,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Center(
                            child: Text(
                              txt!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: context.colors.onSurface,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          SizedBox(height: 62),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      onClick != null ? onClick() : goBack();
                    },
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(15),
                        ),
                        color: context.colors.primary,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(
                          child: Text(
                            "التالي",
                            style: context.textTheme.titleMedium?.copyWith(
                              fontSize: 18,
                              color: context.colors.onPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      );
    },
  );
}
