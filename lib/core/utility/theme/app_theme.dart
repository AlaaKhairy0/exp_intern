import 'package:exp_intern_app/core/utility/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static const lightScheme = ColorScheme.light(
    primary: AppColors.primaryLight,
    onPrimary: AppColors.white,
    secondary: AppColors.secondary,
    tertiary: AppColors.grey,
    surface: AppColors.white,
    onSurface: AppColors.black,
  );

  static ThemeData light = ThemeData(
    textTheme: GoogleFonts.alexandriaTextTheme(ThemeData.light().textTheme),
    primaryTextTheme: GoogleFonts.alexandriaTextTheme(
      ThemeData.light().primaryTextTheme,
    ),
    colorScheme: lightScheme,
    scaffoldBackgroundColor: lightScheme.surface,
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: lightScheme.surface,
      scrolledUnderElevation: 0,
      centerTitle: true,
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.all(lightScheme.onSurface),
      ),
    ),
    switchTheme: SwitchThemeData(
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      thumbColor: WidgetStateProperty.all(lightScheme.onSurface),
      trackColor: WidgetStateProperty.all(lightScheme.tertiary),
      trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: lightScheme.tertiary.withOpacity(.2),
      selectedItemColor:lightScheme.onSurface.withOpacity(.6),
      unselectedItemColor: lightScheme.tertiary,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    drawerTheme:  DrawerThemeData(
      backgroundColor: lightScheme.surface,
      elevation: 0,
    ),
    snackBarTheme: SnackBarThemeData(behavior: SnackBarBehavior.floating),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      shape: CircleBorder(),
      backgroundColor: lightScheme.primary,
    ),
  );
  static const darkScheme = ColorScheme.dark(
    primary: AppColors.primaryDark,
    onPrimary: AppColors.black,
    secondary: AppColors.secondary,
    tertiary: AppColors.grey,
    surface: AppColors.black,
    onSurface: AppColors.white,
  );
  static ThemeData dark = ThemeData(
    textTheme: GoogleFonts.alexandriaTextTheme(ThemeData.dark().textTheme),
    primaryTextTheme: GoogleFonts.alexandriaTextTheme(
      ThemeData.dark().primaryTextTheme,
    ),
    colorScheme: darkScheme,
    scaffoldBackgroundColor: AppColors.black,
    appBarTheme: AppBarTheme(elevation: 0, backgroundColor: AppColors.black),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.all(AppColors.white),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: const Color(0xFF1E1E1E),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey.shade600,
      selectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      unselectedLabelStyle: const TextStyle(fontSize: 12),
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: darkScheme.surface,
      elevation: 0,
    ),
    snackBarTheme: SnackBarThemeData(behavior: SnackBarBehavior.floating),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      shape: CircleBorder(),
      backgroundColor: darkScheme.primary,
    ),

  );
}
