import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/core/utility/all_app_words.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart' hide ContextExtensionss;

import '../../../../core/components/button/button.dart';
import '../../../../core/components/text_filed/text_filed_custom.dart';
import '../../../../core/helper/validation_form.dart';
import '../../../../core/routes/routes.dart';
import '../../../../core/utility/app_theme.dart';
import '../../../../core/utility/validators.dart';
import '../widgets/app_logo.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 40.h),

                const AppLogo(),
                SizedBox(height: 40.h),

                Text(
                  AppAuthWords.forgotPasswordTitle.tr,
                  style: context.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  AppAuthWords.forgotPasswordSubtitle.tr,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colors.tertiary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40.h),

                CustomTextField(
                  controller: _phoneController,
                  label: AppAuthWords.phoneLabel.tr,
                  hint: AppAuthWords.forgotPasswordHint.tr,
                  keyboardType: TextInputType.phone,
                  validator: Validators.validatePhone,
                ),
                SizedBox(height: 32.h),

                CustomButton(
                  text: AppAuthWords.sendButton.tr,
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }
                    goToScreen(
                      screenNames: ScreenNames.resetPassword,
                      arguments: _phoneController.text,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}