import 'package:exp_intern_app/core/utility/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../core/components/text_filed/text_filed_custom.dart';
import '../../../../../../../core/utility/all_app_words.dart';
import '../../../../../../../core/utility/app_theme.dart';

class PreferredContactPersonDialog extends StatelessWidget {

  final TextEditingController phoneController;
  final GlobalKey<FormState> contactPersonKey;

  const PreferredContactPersonDialog(
      {Key? key, required this.contactPersonKey, required this.phoneController})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: contactPersonKey,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(
              HourlyTR.contactPerson.tr,
              style: TextStyle(
                  // fontFamily: AppFonts.fontMedium,
                  fontSize: 17.sp,
                  color: AppColors.mainColor,
                  fontWeight: FontWeight.w500),
            ),
            SizedBox(
              height: 25.sp,
            ),
            CustomTextField(
              keyboardType: TextInputType.phone,
              label: '',
              hint: HourlyTR.contactPersonNumber.tr,
              controller: phoneController,
              validator: Validators.validatePhone,
            ),
            SizedBox(
              height: 8.sp,
            ),
            Text(
              HourlyTR.contactPersonHint.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: AppFonts.fontMedium,
                  fontSize: 12.sp,
                  color: AppColors.red,
                  fontWeight: FontWeight.w500),
            ),
            SizedBox(
              height: 10.sp,
            ),
          ],
        ),
      ),
    );
  }
}
