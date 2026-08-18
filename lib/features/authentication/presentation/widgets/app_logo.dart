import 'package:flutter/material.dart';

import '../../../../core/utility/app_theme.dart';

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