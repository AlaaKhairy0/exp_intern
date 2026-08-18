import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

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
        color: AppColors.black,
      ),
    );
  }
}