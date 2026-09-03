import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import '../../../../core/components/button/button.dart';
import '../../../../core/components/text_filed/text_filed_custom.dart';
import '../../../../core/routes/routes.dart';
import '../../../../core/utility/all_app_words.dart';
import '../../../../core/utility/validators.dart';
import '../widgets/app_logo.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String phoneNumber;

  const ResetPasswordScreen({super.key, required this.phoneNumber});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    otpController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                context.verticalSpace(20),

                const AppLogo(),

                context.verticalSpace(24),

                Text(
                  AppAuthWords.resetPasswordTitle.tr,
                  style: context.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                context.verticalSpace(6),
                Text(
                  '${ AppAuthWords.resetPasswordSubtitle.tr} ${widget.phoneNumber}',
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colors.tertiary,
                  ),
                  textAlign: TextAlign.center,
                ),
                context.verticalSpace(32),
                CustomTextField(
                  label:  AppAuthWords.otpLabel.tr,
                  keyboardType: TextInputType.number,
                  controller: otpController,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'يرجى إدخال رمز التحقق';
                    }
                    return null;
                  },
                ),
                context.verticalSpace(8),

                Wrap(
                  spacing: 4,
                  alignment: WrapAlignment.center,
                  children: [
                    Text(
                      AppAuthWords.didNotReceiveCode.tr,
                      style: context.textTheme.labelLarge,
                    ),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 4,
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            AppAuthWords.resendCodeAfter.tr,
                            style: context.textTheme.labelLarge?.copyWith(
                              color: context.colors.secondary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.access_time,
                          size: 18,
                          color: Colors.teal,
                        ),
                        Text(
                          '00:58',
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colors.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                context.verticalSpace(16),

                CustomTextField(
                  label:  AppAuthWords.newPasswordLabel.tr,
                  isPassword: true,
                  controller: newPasswordController,
                  textInputAction: TextInputAction.next,
                  validator: Validators.validatePassword,
                ),

                CustomTextField(
                  label:  AppAuthWords.confirmNewPasswordLabel.tr,
                  isPassword: true,
                  controller: confirmPasswordController,
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    return Validators.validatePasswordMatch(
                      value,
                      newPasswordController,
                    );
                  },
                ),
                context.verticalSpace(32),

                CustomButton(
                  text:  AppAuthWords.loginButton.tr,

                  onPressed: () {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                    goToWithRemoveRoute(
                      screenNames: ScreenNames.login,
                    );
                  },
                ),
                context.verticalSpace(24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
