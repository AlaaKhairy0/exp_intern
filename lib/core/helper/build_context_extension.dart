import 'package:flutter/material.dart';

extension BuildContextExtensions on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  double get screenHeight => MediaQuery.sizeOf(this).height;

  double widthPct(double percentage) => screenWidth * percentage;

  double heightPct(double percentage) => screenHeight * percentage;

  Widget verticalSpace(double height) => SizedBox(height: (height / 812) * screenHeight);

  Widget horizontalSpace(double width) => SizedBox(width: (width / 375) * screenWidth);

  ThemeData get theme => Theme.of(this);

  ColorScheme get colors => theme.colorScheme;

  TextTheme get textTheme => theme.textTheme;
}