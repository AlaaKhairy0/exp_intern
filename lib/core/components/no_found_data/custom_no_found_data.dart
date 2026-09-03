import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';
import '../../utility/all_app_words.dart';
import '../../utility/app_theme.dart';
import '../custom_image/custom_image.dart';
import '../text/custom_auto_size_text.dart';

class NoFoundData extends StatelessWidget {
  final String? errorMessage;

  const NoFoundData({Key? key, this.errorMessage}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomImage(
          assetImg: AppImage.noDataFound,
          width: 150.w,
          height: 150.h,
        ),
        SizedBox(
          height: 15.h,
        ),
        Padding(
          padding: EdgeInsets.only(left: 10.w, right: 10.w),
          child: CustomTextAutoSize(
            text: errorMessage != null ? errorMessage! : GlobalWords.no_data.tr,
            color: AppColors.mainColor,
            fontSize: 16.sp,
            fontFamily: AppFonts.fontMedium,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
