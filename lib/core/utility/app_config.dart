import 'package:flutter/material.dart';

class AppConfig{
  static Locale currentLang = const Locale('ar');
  static String get langCode => currentLang.languageCode;
  static String appVersion = '20.20.20';
  static String appSource = '1';
}