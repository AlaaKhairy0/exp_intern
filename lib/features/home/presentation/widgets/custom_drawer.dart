import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/local_storage/local_storage.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/utils/routes_manager.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/locale_keys.g.dart';
import 'drawer_item_tile.dart';
import 'wallet_balance_card.dart';

class CustomSideDrawer extends StatelessWidget {
  const CustomSideDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            context.verticalSpace(30),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'محمد مصطفى',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            context.verticalSpace(16),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: WalletBalanceCard(balance: 8022811111.58),
            ),
            context.verticalSpace(12),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    DrawerItemTile(
                      title: LocaleKeys.drawer_dashboard.tr(),
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: LocaleKeys.drawer_notifications.tr(),
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: LocaleKeys.drawer_myContracts.tr(),
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: LocaleKeys.drawer_myOrders.tr(),
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: LocaleKeys.drawer_individualOrders.tr(),
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: LocaleKeys.drawer_myVisits.tr(),
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: LocaleKeys.drawer_supportTickets.tr(),
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: LocaleKeys.drawer_contactUs.tr(),
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: isArabic ? 'English' : 'العربية',
                      onTap: () async {
                        if (isArabic) {
                          await context.setLocale(const Locale('en'));
                        } else {
                          await context.setLocale(const Locale('ar'));
                        }
                      },
                    ),
                    DrawerItemTile(
                      title: LocaleKeys.drawer_logout.tr(),
                      textColor: AppColors.error,
                      onTap: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          RoutesManager.login,
                          (route) => false,
                        );
                        LocalStorage.clearAllData();
                      },
                    ),
                  ],
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              color: context.colors.tertiary.withOpacity(.16),
              child: Row(
                spacing: 4,
                children: [
                  Text(
                    LocaleKeys.drawer_darkMode.tr(),
                    style: context.textTheme.labelLarge,
                  ),
                  Switch(
                    thumbIcon: WidgetStatePropertyAll(
                      Icon(!isDark ? Icons.sunny : Icons.dark_mode_outlined),
                    ),
                    value: isDark,
                    onChanged: (value) {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
