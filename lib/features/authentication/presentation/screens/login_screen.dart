import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart' hide ContextExtensionss;

import '../../../../core/components/button/button.dart';
import '../../../../core/components/text_filed/text_filed_custom.dart';
import '../../../../core/helper/build_context_extension.dart';
import '../../../../core/helper/lang.dart';
import '../../../../core/helper/validation_form.dart';
import '../../../../core/routes/routes.dart';
import '../../../../core/utility/app_setting.dart';
import '../../../../core/utility/app_theme.dart';
import '../../../../generated/locale_keys.g.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/app_logo.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool rememberMe = true;

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          goToWithRemoveRoute(screenNames: ScreenNames.main);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(LocaleKeys.auth_successfulLogin.tr),
              backgroundColor: AppColors.mainColor,
            ),
          );
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.red,
            ),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 40.h),
                  const AppLogo(),
                  SizedBox(height: 24.h),
                  Text(
                    LocaleKeys.auth_loginTitle.tr,
                    style: context.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    LocaleKeys.auth_loginSubtitle.tr,
                    style: context.textTheme.labelLarge?.copyWith(
                      color: context.colors.tertiary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 36.h),
                  CustomTextField(
                    controller: phoneController,
                    labelText: LocaleKeys.auth_phoneLabel.tr,
                    hintText: LocaleKeys.auth_phoneLabel.tr,
                    inputType: TextInputType.phone,
                    textFieldVaidType: TextFieldValidatorType.PhoneNumber,
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    controller: passwordController,
                    labelText: LocaleKeys.auth_passwordLabel.tr,
                    hintText: LocaleKeys.auth_passwordLabel.tr,
                    inputType: TextInputType.visiblePassword,
                    obscureText: true,
                    textFieldVaidType: TextFieldValidatorType.Password,
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        LocaleKeys.auth_forgotPasswordQuestion.tr,
                        style: context.textTheme.labelLarge,
                      ),
                      SizedBox(width: 4.w),
                      GestureDetector(
                        onTap: () {
                          goToScreen(screenNames: ScreenNames.forgotPassword);
                        },
                        child: Text(
                          LocaleKeys.auth_resetPassword.tr,
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colors.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 36.h),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      if (state is AuthLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      return CustomButton(
                        text: LocaleKeys.auth_loginButton.tr,
                        onPressed: () {
                          if (!formKey.currentState!.validate()) {
                            return;
                          }
                          context.read<AuthCubit>().login(
                            email: phoneController.text.trim(),
                            password: passwordController.text.trim(),
                            rememberMe: rememberMe,
                          );
                        },
                      );
                    },
                  ),
                  SizedBox(height: 40.h),
                  Wrap(
                    spacing: 4.w,
                    alignment: WrapAlignment.center,
                    children: [
                      Text(
                        LocaleKeys.auth_doNotHaveAccount.tr,
                        style: context.textTheme.labelLarge,
                      ),
                      GestureDetector(
                        onTap: () {
                          goToScreenpopAndPushNamed(
                            screenNames: ScreenNames.register,
                          );
                        },
                        child: Text(
                          LocaleKeys.auth_createNewAccount.tr,
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colors.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  GestureDetector(
                    onTap: () {
                      goToWithRemoveRoute(screenNames: ScreenNames.main);
                    },
                    child: Text(
                      LocaleKeys.auth_skipNow.tr,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Padding(
                    padding: EdgeInsets.only(bottom: 24.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('English', style: context.textTheme.labelLarge),
                        SizedBox(width: 8.w),
                        Switch(
                          value: isArabic,
                          onChanged: (value) async {
                            final targetLocale = value
                                ? const Locale('ar')
                                : const Locale('en');
                            await Lang.changeLang(targetLocale);
                            setState(() {});
                          },
                        ),
                        SizedBox(width: 8.w),
                        Text('العربية', style: context.textTheme.labelLarge),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}