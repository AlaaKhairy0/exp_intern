import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utility/app_theme.dart';
import 'Text/custom_text.dart';

class ContactSanadNotesHint extends StatelessWidget {
  final String? hint;
  const ContactSanadNotesHint({
    super.key,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
          color: AppColors.secondaryColor,
          borderRadius: BorderRadiusDirectional.all(
            Radius.circular(14.sp),
          )),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.info,
            color: AppColors.black,
          ),
          4.horizontalSpace,
          Expanded(
            child: CustomText(
              height: 1.6,
              text: hint ?? "",
              fontSize: 14.sp,
              fontFamily: AppFonts.fontBold,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}
