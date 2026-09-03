import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../components/custom_image/custom_image.dart';
import '../utility/all_app_words.dart';

shiftSwitcherImage({required int shiftId}) {
  switch (shiftId) {
    case 2:
      return  Container(
        height: 38.h,
        width: 38.h,
        margin:  EdgeInsets.symmetric(horizontal: 30.w, vertical: 12.h),
        child: const Center(child: CustomImage(assetImg: AppImage.night)),
      );
    case 3:
      return  Container(
        height: 38.h,
        width: 38.h,
        margin:  EdgeInsets.symmetric(horizontal: 30.w, vertical: 12.h),
        child: const Center(child: CustomImage(assetImg: AppImage.allDay)),
      );
    default:
      return  Container(
        height: 38.h,
        width: 38.h,
        margin:  EdgeInsets.symmetric(horizontal: 30.w, vertical: 16.h),
        child: const Center(child: CustomImage(assetImg: AppImage.sun)),
      );
  }
}
