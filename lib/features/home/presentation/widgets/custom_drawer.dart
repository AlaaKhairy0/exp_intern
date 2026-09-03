import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/core/utility/all_app_words.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import '../../../../core/helper/lang.dart';
import '../../../../core/helper/local_store.dart';
import '../../../../core/routes/routes.dart';
import '../../../../core/utility/app_setting.dart';
import '../../../../core/utility/app_theme.dart';
import '../../../../core/utility/local_storge_key.dart';
import 'drawer_item_tile.dart';
import 'wallet_balance_card.dart';

class CustomSideDrawer extends StatelessWidget {
  const CustomSideDrawer({super.key});

  @override
  Widget build(BuildContext context) {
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
                      title: AppDrawerWords.dashboard.tr,
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: AppDrawerWords.notifications.tr,
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: AppDrawerWords.myContracts.tr,
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title:AppDrawerWords.myOrders.tr,
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: AppDrawerWords.individualOrders.tr,
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: AppDrawerWords.myVisits.tr,
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: AppDrawerWords.supportTickets.tr,
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: AppDrawerWords.contactUs.tr,
                      onTap: () {},
                    ),
                    DrawerItemTile(
                      title: isArabic ? 'English' : 'العربية',
                      onTap: () async {
                        if (isArabic) {
                          await Lang.changeLang(Locale('en'));
                        } else {
                          await Lang.changeLang(Locale('ar'));

                        }
                      },
                    ),
                    DrawerItemTile(
                      title: AppDrawerWords.logout.tr,
                      textColor: AppColors.red,
                      onTap: () {
                        goToWithRemoveRoute(screenNames: ScreenNames.login);
                        AppLocalStore.removeString(LocalStoreNames.userData);
                        AppLocalStore.removeString(LocalStoreNames.appToken);
                      },
                    ),
                  ],
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              color: AppColors.kGrey2Color,
              child: Row(
                spacing: 4,
                children: [
                  Text(
                    AppDrawerWords.darkMode.tr,
                    style: context.textTheme.labelLarge,
                  ),
                  Switch(
                    thumbIcon: WidgetStatePropertyAll(
                      Icon(!isDark ? Icons.sunny : Icons.dark_mode_outlined,color: AppColors.white,),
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
