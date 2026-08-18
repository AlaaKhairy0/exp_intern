import 'package:flutter/material.dart';

import 'app_setting.dart';

part 'app_colors.dart';

part 'app_fonts.dart';

final ThemeData appTheme = ThemeData(
  useMaterial3: false,
  primaryColor: AppColors.mainColor,
  scaffoldBackgroundColor: AppColors.white,
  // colorScheme: ColorScheme.fromSwatch().copyWith(secondary: AppColors.white),
  appBarTheme: AppBarTheme(
      color:AppColors.white,
      elevation:0,
      ),
);

class AppStyle {
  static LinearGradient bgLinearGradientGray() {
    return const LinearGradient(
        begin: Alignment.centerRight,
        end: Alignment.centerLeft,
        colors: [
          Color.fromRGBO(90, 91, 92, 1.0),
          Color.fromRGBO(90, 91, 92, 1.0),
        ]);
  }

  static LinearGradient bgLinearGradientGrayFP() {
    return LinearGradient(
        begin: isArabic ? Alignment.centerRight : Alignment.centerLeft,
        end: isArabic ? Alignment.centerLeft : Alignment.centerRight,
        colors: [AppColors.secondaryColor, const Color.fromRGBO(130, 131, 133, 1)]);
  }

  static LinearGradient bgLinearGradientBrand() {
    return const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Color.fromRGBO(192, 0, 111, 1),
          Color.fromRGBO(255, 14, 157, 1)
        ]);
  }

  static LinearGradient bgLinearGradientBrandDrawerBt() {
    return const LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [
          Color.fromRGBO(192, 0, 111, 1),
          Color.fromRGBO(255, 14, 157, 1)
        ]);
  }

  static LinearGradient bgLinearGradientDrawer() {
    return const LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.center,
        stops: [
          0.0,
          0.6
        ],
        colors: [
          Color.fromRGBO(0, 0, 0, 0.03),
          Color.fromRGBO(0, 0, 0, 0),
        ]);
  }

  static LinearGradient bgLinearGradientLoader() {
    return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color.fromRGBO(1, 6, 0, 0.15),
          Color.fromRGBO(0, 0, 0, 0),
        ]);
  }

  static LinearGradient bgLinearGradientBrand2() {
    return const LinearGradient(
        begin: Alignment.centerRight,
        end: Alignment.centerLeft,
        colors: [
          Color.fromRGBO(192, 0, 111, 1),
          Color.fromRGBO(255, 14, 157, 1)
        ]);
  }

  static get whiteGradient {
    return const LinearGradient(colors: [
      Colors.white,
      Colors.white,
    ]);
  }
}
