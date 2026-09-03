import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';

import '../../../../../../../core/components/check_box/check_box_custom.dart';
import '../../../../../../../core/routes/routes.dart';
import '../../../../../../../core/utility/all_app_words.dart';
import '../../../../../../../core/utility/app_theme.dart';

class CheckTerms extends StatelessWidget {
  final bool value ;
  final String? serviceId;
  final ValueNotifier<bool> checkTermsAccept = ValueNotifier(false);
  final Function(bool) onChange ;
    CheckTerms({Key? key, this.serviceId , required this.onChange , required this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      builder: (BuildContext context, bool val, Widget? child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CustomCheckbox(
                  label: const SizedBox(),
                  // label: Row(
                  //   children: [
                  //     CustomTextAutoSize(
                  //       text: HourlyTR.agreeon.tr,
                  //       fontSize: 14.h,
                  //       fontFamily: AppFonts.fontMedium,
                  //       color: AppColors.black.withOpacity(.6),
                  //     ),
                  //     SizedBox(width:5),
                  //   ],
                  // ),
                  value: value,
                  onChanged: (value) {
                    onChange(value!);
                  },
                ),
                GestureDetector(
                  onTap: () {
                    // goToScreen(
                    //     screenNames: ScreenNames.termsScreen,
                    //     arguments: serviceId);
                  },
                  child:
                  RichText(
                    text:  TextSpan(

                        children: [
                      TextSpan(
                          text:  "${HourlyTR.agreeon.tr} ", style:TextStyle(
                            // fontFamily: AppFonts.fontRegular,
                        fontWeight: AppFonts.w400,
                            fontSize: 14.sp,
                            color: AppColors.black,
                          ),
                      ),
                      TextSpan(
                          text: HourlyTR.termsandcondithion.tr,
                          style: TextStyle(
                            fontFamily: AppFonts.fontRegular,
                            fontSize: 14.sp,
                            color: AppColors.mainColor,
                          ),
                      ),
                    ]),
                  ),
                )
              ],
            ),
          ],
        );
      },
      valueListenable: checkTermsAccept,
    );
  }
}
