import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../routes/routes.dart';
import '../../utility/all_app_words.dart';
import '../../utility/app_theme.dart';
import '../Text/custom_text.dart';

customAlertMessage(
    {required String? txt,
    required String alertType,
    bool isBarrierDismissible = false,
    Function? onClick}) async {
  return await showDialog(
    barrierDismissible: isBarrierDismissible,
    context: Get.context!,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return SimpleDialog(
            insetPadding: EdgeInsets.all(20.sp),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(15.sp))),
            contentPadding: const EdgeInsets.all(0),
            title: CustomText(
              text: alertType,
              fontSize: 18.sp,
              fontFamily: AppFonts.fontMedium,
              fontWeight: AppFonts.w700,
              textAlign: TextAlign.center,
              color: AppColors.mainColor,
            ),
            children: [
              Stack(
                // overflow: Overflow.visible,
                alignment: AlignmentDirectional.bottomCenter,
                children: [
                  Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 16.h, horizontal: 32.w),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Center(
                            child: Text(
                              txt!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: AppFonts.fontRegular,
                                color: AppColors.textBlack,
                                fontSize: 16.sp,
                              ),
                            ),
                          ),
                          SizedBox(height: 62.h)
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
                              bottomLeft: Radius.circular(15.sp),
                              bottomRight: Radius.circular(15.sp)),
                          color: AppColors.mainColor),
                      child: Padding(
                        padding: EdgeInsets.all(16.sp),
                        child: Center(
                          child: CustomText(
                            text: GlobalWords.ok.tr,
                            fontSize: 18.sp,
                            fontFamily: AppFonts.fontMedium,
                            color: AppColors.white,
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
