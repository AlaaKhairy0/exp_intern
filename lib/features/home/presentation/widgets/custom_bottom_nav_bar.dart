import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utility/all_app_words.dart';
import '../../../../core/utility/app_theme.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: List.generate(5, (index) {
        return BottomNavigationBarItem(
          icon: Padding(
            padding: const EdgeInsets.only(bottom: 6.0),
            child: CircleAvatar(
              radius: 8,
              backgroundColor: currentIndex == index
                  ? AppColors.kGreyColor
                  : AppColors.grey,
            ),
          ),
          label: _getLabelByIndex(index),
        );
      }),
    );
  }

  String _getLabelByIndex(int index) {
    switch (index) {
      case 0: return AppNavBarWords.home.tr;
      case 1: return AppNavBarWords.contract.tr;
      case 2: return AppNavBarWords.myOrders.tr;
      case 3: return AppNavBarWords.offers.tr;
      case 4: return AppNavBarWords.contactUs.tr;
      default: return '';
    }
  }
}