import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';

import '../../generated/assets.dart';
import '../utility/all_app_words.dart';
import '../utility/app_theme.dart';
import 'Text/custom_text.dart';
import 'custom_image/custom_image.dart';

class PromissoryNoteHint extends StatelessWidget {
  const PromissoryNoteHint({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      padding: EdgeInsets.all(16.sp),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.sp),
        color: AppColors.kGreyColor,
      ),
      child: Row(
        children: [
          CustomImage(
            assetImg: Assets.imgNafez,
          ),
          12.horizontalSpace,
          Expanded(child: CustomText(text: IndivL.sanadNoteHint2.tr, color: AppColors.white, fontSize: 12.sp))
        ],
      ),
    );
  }
}
