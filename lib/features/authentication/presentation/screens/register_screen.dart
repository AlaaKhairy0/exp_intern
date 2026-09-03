import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import '../../../../core/components/button/button.dart';
import '../../../../core/components/text_filed/text_filed_custom.dart';
import '../../../../core/routes/routes.dart';
import '../../../../core/utility/all_app_words.dart';
import '../../../../core/utility/validators.dart';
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
                  AppAuthWords.registerTitle.tr,
                  style: context.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                context.verticalSpace(4),
                Text(
                  AppAuthWords.registerSubtitle.tr,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colors.tertiary,
                  ),
                ),
                context.verticalSpace(4),

                CustomTextField(
                  label: AppAuthWords.firstNameLabel.tr,
                  controller: firstNameController,
                  validator: Validators.validateName,
                ),
                CustomTextField(
                  label: AppAuthWords.middleNameLabel.tr,
                  controller: middleNameController,
                  validator: Validators.validateName,
                ),
                CustomTextField(
                  label:AppAuthWords.lastNameLabel.tr,
                  controller: lastNameController,
                  validator: Validators.validateName,
                ),
                CustomTextField(
                  label: AppAuthWords.phoneLabel.tr,
                  keyboardType: TextInputType.phone,
                  controller: phoneController,
                  validator: Validators.validatePhone,
                ),
                CustomTextField(
                  label: AppAuthWords.emailLabel.tr,
                  keyboardType: TextInputType.emailAddress,
                  controller: emailController,
                  validator: Validators.validateEmail,
                ),
                CustomTextField(
                  label: AppAuthWords.passwordLabel.tr,
                  isPassword: true,
                  controller: passwordController,
                  validator: Validators.validatePassword,
                ),
                CustomTextField(
                  label: AppAuthWords.confirmNewPasswordLabel.tr,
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
                  text: AppAuthWords.registerButton.tr,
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
                      AppAuthWords.alreadyHaveAccount.tr,
                      style: context.textTheme.labelLarge,
                    ),
                    GestureDetector(
                      onTap: () {
                        goToScreenPushNamedAndpop(screenNames: ScreenNames.login);
                      },
                      child: Text(
                        AppAuthWords.loginButton.tr,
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
