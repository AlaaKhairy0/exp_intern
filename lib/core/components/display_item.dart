import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../helper/get_rial_span.dart';
import '../utility/all_app_words.dart';
import '../utility/app_setting.dart';
import '../utility/app_theme.dart';
import 'Text/custom_text.dart';
import 'custom_image/custom_image.dart';

disPlayItem({String? key, String? val, String? define, Color? textColor, double? fontSize}) {
  String backendText = "1 شهر 2850 ريال باقه اندونسيا";
  return val != null && val.length > 40
      ? SizedBox(
          width: 1.sw,
          child:
              Wrap(verticalDirection: VerticalDirection.down, crossAxisAlignment: WrapCrossAlignment.center, children: [
            CustomImage(
              assetImg: AppImage.item,
              height: 12.w,
              color: AppColors.mainColor,
            ),
            SizedBox(
              width: 8.w,
            ),
            CustomText(
              text: "$key : ",
              fontSize: 14.sp,
              height: 1.5,
              fontFamily: AppFonts.fontRegular,
              color: textColor ?? AppColors.black,
            ),
            SizedBox(
              width: 8.w,
            ),
            CustomText(
              text: val.toString(),
              fontSize: fontSize ?? 14.sp,
              fontFamily: AppFonts.fontRegular,
              textAlign: TextAlign.start,
              maxLines: 4,
              height: 1.5,
              color: textColor ?? AppColors.black,
            ),
            SizedBox(
              height: 4.w,
            ),
            CustomText(
              text: define.toString(),
              height: 1.5,
              fontSize: fontSize ?? 14.sp,
              fontFamily: AppFonts.sarFont,
              color: textColor ?? AppColors.black,
            ),
          ]),
        )
      : FittedBox(
          alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
          fit: BoxFit.scaleDown,
          child: Row(children: [
            CustomImage(
              assetImg: AppImage.item,
              height: 12.w,
              color: AppColors.mainColor,
            ),
            SizedBox(
              width: 8.w,
            ),
            CustomText(
              text: "$key : ",
              height: 1.5,
              fontSize: 14.sp,
              fontFamily: AppFonts.fontRegular,
              color: textColor ?? AppColors.black,
            ),
            GetRialSpan(
              inputText: val.toString(),
            ).buildStyledText(
              style: TextStyle(
                fontSize: fontSize ?? 14.sp,
                fontFamily: AppFonts.fontRegular,
                color: textColor ?? AppColors.black,
                // height: 1.9,
              ),
              // maxLines: 4,
            ),
            // CustomText(
            //   text: val.toString(),
            //   height: 1.5,
            //   fontSize: fontSize ?? 14.sp,
            //   fontFamily: AppFonts.fontRegular,
            //   color: textColor ?? AppColors.black,
            // ),
            SizedBox(
              width: 4.w,
            ),
            CustomText(
              text: define.toString(),
              height: 1.5,
              fontSize: (fontSize ?? 14.sp) + 2.sp,
              fontFamily: AppFonts.sarFont,
              color: textColor ?? AppColors.black,
            ),
          ]));
}
