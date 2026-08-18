import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../generated/locale_keys.g.dart';

class Validators {
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return LocaleKeys.auth_phoneValidationEmpty.tr();
    }
    final phoneRegex = RegExp(r'^[0-9]{9,15}$');
    if (!phoneRegex.hasMatch(value.trim())) {
      return LocaleKeys.auth_phoneValidationInvalid.tr();
    }
    return null;
  }
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return LocaleKeys.auth_nameValidationEmpty.tr();
    }
    if (value.trim().length < 2) {
      return LocaleKeys.auth_nameValidationShort.tr();
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return LocaleKeys.auth_emailValidationEmpty.tr();
    }
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    if (!emailRegex.hasMatch(value.trim())) {
      return LocaleKeys.auth_emailValidationInvalid.tr();
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.auth_passwordValidationEmpty.tr();
    }
    if (value.length < 6) {
      return LocaleKeys.auth_passwordValidationShort.tr();
    }
    return null;
  }
  static String? validatePasswordMatch(
    String? value,
    TextEditingController passwordController,
  ) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.auth_confirmPasswordValidationEmpty.tr();
    }
    if (value != passwordController.text) {
      return LocaleKeys.auth_passwordsDoNotMatch.tr();
    }
    return null;
  }
}
