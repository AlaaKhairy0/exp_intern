import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../helper/get_rial_span.dart';
import '../../routes/routes.dart';
import '../../utility/app_theme.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final double? height;
  final double? width;
  final double? radius;
  final Function? onPressed;
  final double? fontSize;
  final Color? color;
  final Color? colorFont;
  final bool isButtonBorder;
  final bool addArrow;
  final Color? borderColor;
  final List<BoxShadow>? shadows;

  const CustomButton({
    super.key,
    this.height,
    this.width,
    this.radius,
    this.onPressed,
    this.fontSize,
    required this.text,
    this.colorFont,
    this.addArrow = false,
    this.isButtonBorder = false,
    this.color,
    this.borderColor,
    this.shadows,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 52.h,
      width: width,
      decoration: BoxDecoration(
          boxShadow: shadows ?? [],
          borderRadius: BorderRadius.circular(radius ?? 20),
          color: isButtonBorder ? Colors.transparent : color ?? AppColors.mainColor,
          border: isButtonBorder
              ? Border.all(color: borderColor == null ? AppColors.secondaryColor : borderColor!, width: 1)
              : null),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(radius ?? 20.sp),
          onTap: () {
            onPressed == null ? goBack() : onPressed!();
          },
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: GetRialSpan(inputText: text).buildStyledText(
                      style: TextStyle(
                        fontSize: fontSize ?? 20.sp,
                        fontFamily: AppFonts.fontRegular,

                        color: colorFont ?? Colors.white,
                      ),
                      maxLines: 1),
                  // child: CustomText(
                  //   text: text,
                  //   fontSize: fontSize ?? 20.sp,
                  //   fontFamily: AppFonts.fontRegular,
                  //   color: colorFont ?? Colors.white,
                  //   maxLines: 1,
                  // ),
                ),
                if (addArrow)
                  SizedBox(
                    width: 8.w,
                  ),
                if (addArrow)
                  Icon(
                    Icons.arrow_forward_ios_outlined,
                    color: AppColors.white,
                    size: 20,
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
