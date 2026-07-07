import 'package:exp_intern_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {

  const AppLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      'Logo',
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryLight,
      ),
    );
  }
}