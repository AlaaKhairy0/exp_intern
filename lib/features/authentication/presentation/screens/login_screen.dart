import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/utils/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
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
    bool isArabic = context.locale.languageCode == 'ar';
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.pushReplacementNamed(context, RoutesManager.main);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(LocaleKeys.auth_successfulLogin.tr()),
              backgroundColor: AppColors.success,
            ),
          );
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  context.verticalSpace(40),
                  const AppLogo(),
                  context.verticalSpace(24),
                  Text(
                    LocaleKeys.auth_loginTitle.tr(),
                    style: context.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  context.verticalSpace(4),
                  Text(
                    LocaleKeys.auth_loginSubtitle.tr(),
                    style: context.textTheme.labelLarge?.copyWith(
                      color: context.colors.tertiary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  context.verticalSpace(36),
                  CustomTextField(
                    label: LocaleKeys.auth_phoneLabel.tr(),
                    keyboardType: TextInputType.phone,
                    controller: phoneController,
                    validator: Validators.validatePhone,
                  ),

                  CustomTextField(
                    label: LocaleKeys.auth_passwordLabel.tr(),
                    isPassword: true,
                    controller: passwordController,
                    validator: Validators.validatePassword,
                  ),
                  context.verticalSpace(4),
                  Row(
                    spacing: 4,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        LocaleKeys.auth_forgotPasswordQuestion.tr(),
                        style: context.textTheme.labelLarge,
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            RoutesManager.forgotPassword,
                          );
                        },
                        child: Text(
                          LocaleKeys.auth_resetPassword.tr(),
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colors.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  context.verticalSpace(36),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      if (state is AuthLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      return CustomButton(
                        text: LocaleKeys.auth_loginButton.tr(),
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
                  context.verticalSpace(40),
                  Wrap(
                    spacing: 4,
                    alignment: WrapAlignment.center,
                    children: [
                      Text(
                        LocaleKeys.auth_doNotHaveAccount.tr(),
                        style: context.textTheme.labelLarge,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacementNamed(
                            context,
                            RoutesManager.register,
                          );
                        },
                        child: Text(
                          LocaleKeys.auth_createNewAccount.tr(),
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colors.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  context.verticalSpace(24),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacementNamed(
                        context,

                        RoutesManager.main,
                      );
                    },

                    child: Text(
                      LocaleKeys.auth_skipNow.tr(),

                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  context.verticalSpace(16),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('English', style: context.textTheme.labelLarge),
                        context.horizontalSpace(8),
                        Switch(
                          value: isArabic,
                          onChanged: (value) async {
                            setState(() {
                              isArabic = value;
                            });
                            if (isArabic) {
                              await context.setLocale(const Locale('ar'));
                              AppConfig.currentLang = const Locale('ar');
                            } else {
                              await context.setLocale(const Locale('en'));
                              AppConfig.currentLang = const Locale('en');
                            }
                          },
                        ),

                        context.horizontalSpace(8),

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