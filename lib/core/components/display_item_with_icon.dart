import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import '../helper/get_rial_span.dart';
import '../utility/all_app_words.dart';
import '../utility/app_setting.dart';
import '../utility/app_theme.dart';
import 'Text/custom_text.dart';
import 'custom_image/custom_image.dart';

disPlayItemWithIcon({String? key, String? val, String? define, Color? textColor, double? fontSize}) {
  log('key: ${key?.tr}, val: $val, define: $define');
  return val != null && val.length > 40
      ? SizedBox(
          width: 1.sw,
          child:
              Wrap(verticalDirection: VerticalDirection.down, crossAxisAlignment: WrapCrossAlignment.center, children: [
            CustomImage(
              assetImg: AppImage.item,
              color: AppColors.mainColor,
              height: 20.h,
              width: 20.w,
            ),
            SizedBox(
              width: 8.w,
            ),
            CustomText(
              text: "$key :",
              fontSize: 16.sp,
              height: 1.9,
              fontFamily: AppFonts.fontRegular,
              color: textColor ?? AppColors.black,
            ),
            SizedBox(
              width: 8.w,
            ),
            GetRialSpan(
              inputText: val.toString(),
            ).buildStyledText(
              style: TextStyle(
                fontSize: fontSize ?? 16.sp,
                fontFamily: AppFonts.fontRegular,
                color: textColor ?? AppColors.black,
                height: 1.9,
              ),
            ),
            // CustomText(
            //   text: val.toString(),
            //   fontSize: fontSize ?? 16.sp,
            //   fontFamily: AppFonts.fontRegular,
            //   textAlign: TextAlign.start,
            //   height: 1.9,
            //   color: textColor ?? AppColors.black,
            // ),
            SizedBox(
              width: define == null ? 0 : 4.w,
            ),
            define == null
                ? const SizedBox()
                : CustomText(
                    text: define.toString(),
                    // height: 1.9,
                    fontSize: fontSize ?? 16.sp,
                    fontFamily: define == GlobalWords.rial.tr ? AppFonts.sarFont : AppFonts.fontRegular,
                    color: textColor ?? AppColors.black,
                  ),
          ]),
        )
      : FittedBox(
          alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
          fit: BoxFit.scaleDown,
          child: Row(children: [
            CustomImage(
              color: AppColors.mainColor,
              assetImg: AppImage.item,
              height: 20.h,
              width: 20.w,
            ),
            SizedBox(
              width: 8.w,
            ),
            CustomText(
              text: "$key :",
              fontSize: 16.sp,
              height: 1.9,
              fontFamily: AppFonts.fontRegular,
              color: textColor ?? AppColors.black,
            ),
            SizedBox(
              width: 8.w,
            ),
            GetRialSpan(
              inputText: val.toString(),
            ).buildStyledText(
              style: TextStyle(
                fontSize: fontSize ?? 16.sp,
                fontFamily: AppFonts.fontRegular,
                color: textColor ?? AppColors.black,
                // height: 1.9,
              ),
              maxLines: 4,
            ),
            // CustomText(
            //   text: val.toString(),
            //   fontSize: fontSize ?? 16.sp,
            //   fontFamily: AppFonts.fontRegular,
            //   textAlign: TextAlign.start,
            //   maxLines: 4,
            //   height: 1.9,
            //   color: textColor ?? AppColors.black,
            // ),
            SizedBox(
              width: 4.w,
            ),
            CustomText(
              text: define.toString(),
              // height: 1.9,
              fontSize: (fontSize ?? 16.sp) + 4,
              fontFamily: AppFonts.sarFont,
              color: textColor ?? AppColors.black,
            ),
          ]));
}
