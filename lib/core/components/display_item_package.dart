import 'package:exp_intern_app/core/components/text/custom_auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../utility/app_setting.dart';
import '../utility/app_theme.dart';

class DisplayItemPackage extends StatelessWidget {
  final String? keyValue ;
  final String? value;
  final String? type;
  const DisplayItemPackage({Key? key, this.keyValue , this.value , this.type}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
      fit: BoxFit.scaleDown,
      child: Row(
        children: [

          CustomTextAutoSize(
            text: keyValue.toString(),
            fontSize: 16.sp,
            fontFamily: AppFonts.fontBold,
            fontWeight: AppFonts.w700,
            color: AppColors.black,
            maxLines: 1,
            height: 1.4,
          ),

          SizedBox(
            width: 6.w,
          ),
          CustomTextAutoSize(
            text: value!.toString(),
            fontSize: 16.sp,
            fontFamily: AppFonts.fontBold,
            fontWeight: AppFonts.w700,
            color: AppColors.mainColor,
            maxLines: 1,
            height: 1.4,
          ),
          SizedBox(
            width: 4.w,
          ),
          CustomTextAutoSize(
            text: type!.toString(),
            fontSize: 16.sp,
            fontFamily: AppFonts.fontBold,
            color: AppColors.black,
            maxLines: 1,
            height: 1.4,
          ),

        ],
      ),
    );
  }
}
