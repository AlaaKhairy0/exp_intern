import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'all_app_words.dart';

class Validators {
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppAuthWords.phoneValidationEmpty.tr;
    }
    final phoneRegex = RegExp(r'^[0-9]{9,15}$');
    if (!phoneRegex.hasMatch(value.trim())) {
      return AppAuthWords.phoneValidationInvalid.tr;
    }
    return null;
  }
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppAuthWords.nameValidationEmpty.tr;
    }
    if (value.trim().length < 2) {
      return AppAuthWords.nameValidationShort.tr;
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppAuthWords.emailValidationEmpty.tr;
    }
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    if (!emailRegex.hasMatch(value.trim())) {
      return AppAuthWords.emailValidationInvalid.tr;
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppAuthWords.passwordValidationEmpty.tr;
    }
    if (value.length < 6) {
      return AppAuthWords.passwordValidationShort.tr;
    }
    return null;
  }
  static String? validatePasswordMatch(
      String? value,
      TextEditingController passwordController,
      ) {
    if (value == null || value.isEmpty) {
      return AppAuthWords.confirmPasswordValidationEmpty.tr;
    }
    if (value != passwordController.text) {
      return AppAuthWords.passwordsDoNotMatch.tr;
    }
    return null;
  }
}