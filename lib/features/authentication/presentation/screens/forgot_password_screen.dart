import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/utils/routes_manager.dart';
import 'package:exp_intern_app/core/utils/validators.dart';
import 'package:exp_intern_app/features/authentication/presentation/widgets/app_logo.dart';
import 'package:flutter/material.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../generated/locale_keys.g.dart';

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
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                context.verticalSpace(40),

                const AppLogo(),
                context.verticalSpace(40),

                Text(
                  LocaleKeys.auth_forgotPasswordTitle.tr(),
                  style: context.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),                ),
                context.verticalSpace(6),
                Text(
                  LocaleKeys.auth_forgotPasswordSubtitle.tr(),
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colors.tertiary,
                  ),
                  textAlign: TextAlign.center,
                ),
                context.verticalSpace(40),

                CustomTextField(
                  controller: _phoneController,
                  label: LocaleKeys.auth_phoneLabel.tr(),
                  hint: LocaleKeys.auth_forgotPasswordHint.tr(),
                  keyboardType: TextInputType.phone,
                  validator: Validators.validatePhone,
                ),
                context.verticalSpace(32),

                CustomButton(
                  text: LocaleKeys.auth_sendButton.tr(),
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }
                    Navigator.pushNamed(
                      context,
                      RoutesManager.resetPassword,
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
