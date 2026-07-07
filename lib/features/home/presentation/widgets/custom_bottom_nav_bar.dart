import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import '../../../../generated/locale_keys.g.dart';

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
                  ? context.colors.onSurface.withOpacity(.6)
                  : context.colors.tertiary,
            ),
          ),
          label: _getLabelByIndex(index),
        );
      }),
    );
  }

  String _getLabelByIndex(int index) {
    switch (index) {
      case 0: return LocaleKeys.navBar_home.tr();
      case 1: return LocaleKeys.navBar_contract.tr();
      case 2: return LocaleKeys.navBar_myOrders.tr();
      case 3: return LocaleKeys.navBar_offers.tr();
      case 4: return LocaleKeys.navBar_contactUs.tr();
      default: return '';
    }
  }
}