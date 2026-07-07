import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/utils/routes_manager.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../generated/locale_keys.g.dart';
import '../widgets/app_logo.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController middleNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    firstNameController.dispose();
    middleNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                context.verticalSpace(16),

                Text(
                  LocaleKeys.auth_registerTitle.tr(),
                  style: context.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                context.verticalSpace(4),
                Text(
                  LocaleKeys.auth_registerSubtitle.tr(),
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colors.tertiary,
                  ),
                ),
                context.verticalSpace(4),

                CustomTextField(
                  label: LocaleKeys.auth_firstNameLabel.tr(),
                  controller: firstNameController,
                  validator: Validators.validateName,
                ),
                CustomTextField(
                  label: LocaleKeys.auth_middleNameLabel.tr(),
                  controller: middleNameController,
                  validator: Validators.validateName,
                ),
                CustomTextField(
                  label: LocaleKeys.auth_lastNameLabel.tr(),
                  controller: lastNameController,
                  validator: Validators.validateName,
                ),
                CustomTextField(
                  label: LocaleKeys.auth_phoneLabel.tr(),
                  keyboardType: TextInputType.phone,
                  controller: phoneController,
                  validator: Validators.validatePhone,
                ),
                CustomTextField(
                  label: LocaleKeys.auth_emailLabel.tr(),
                  keyboardType: TextInputType.emailAddress,
                  controller: emailController,
                  validator: Validators.validateEmail,
                ),
                CustomTextField(
                  label: LocaleKeys.auth_passwordLabel.tr(),
                  isPassword: true,
                  controller: passwordController,
                  validator: Validators.validatePassword,
                ),
                CustomTextField(
                  label: LocaleKeys.auth_confirmNewPasswordLabel.tr(),
                  isPassword: true,
                  validator: (value) {
                    return Validators.validatePasswordMatch(
                      value,
                      passwordController,
                    );
                  },
                ),

                context.verticalSpace(24),

                CustomButton(
                  text: LocaleKeys.auth_registerButton.tr(),
                  onPressed: () {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                  },
                ),
                context.verticalSpace(16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      LocaleKeys.auth_alreadyHaveAccount.tr(),
                      style: context.textTheme.labelLarge,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RoutesManager.login,
                        );
                      },
                      child: Text(
                        LocaleKeys.auth_loginButton.tr(),
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colors.secondary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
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
