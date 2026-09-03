
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../generated/assets.dart';
import '../../routes/routes.dart';
import '../../utility/all_app_words.dart';
import '../../utility/app_theme.dart';
import '../text/custom_auto_size_text.dart';


class CustomAppBar extends PreferredSize {
  final String textAppBar;
  final bool showNotification;
  final bool isHome;
  final bool isLogin;
  final Function? onBackPressed;

  CustomAppBar({
    super.key,
    required this.textAppBar,
    this.showNotification = true,
    this.isHome = false,
    this.isLogin = false,
    this.onBackPressed,
  }) : super(child: const SizedBox(), preferredSize: Size.fromHeight(75.h));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: isHome ? 10.0 : 0.0,
      leading: isHome
          ? GestureDetector(
              onTap: () {
                // if (BlocProvider.of<UserCubit>(Get.context!, listen: false).iSUserVisitor != true) {
                //   goToScreen(screenNames: ScreenNames.userProfileScreen);
                // }
              },
              child: Padding(
                padding: EdgeInsetsDirectional.only(start: 8.w),
                child: SvgPicture.asset(AppImage.personal, height: 100),
              ),
            )
          : isLogin
          ? null
          : IconButton(
              onPressed: () {
                if (Navigator.canPop(context)) {
                  onBackPressed == null ? goBack() : onBackPressed!();
                } else {
                  onBackPressed == null ? goToWithRemoveRoute(screenNames: ScreenNames.main) : onBackPressed!();
                }
              },
              icon: const Icon(Icons.arrow_back_ios, size: 27, color: AppColors.mainColor),
            ),
      title: isHome
          ? GestureDetector(
              onTap: () {
                // if (BlocProvider.of<UserCubit>(Get.context!, listen: false).iSUserVisitor != true) {
                //   goToScreen(screenNames: ScreenNames.userProfileScreen);
                // }
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 7.h),
                  CustomTextAutoSize(
                    text: textAppBar,
                    color: AppColors.black,
                    fontSize: 18.sp,
                    fontFamily: AppFonts.fontMedium,
                  ),
                  SizedBox(height: 4.h),
                  CustomTextAutoSize(
                    text: AppWords.happy.tr,
                    color: AppColors.black,
                    fontSize: 12.sp,
                    fontFamily: AppFonts.fontRegular,
                  ),
                ],
              ),
            )
          : isLogin
          ? Padding(
              padding: EdgeInsetsDirectional.only(start: 26.w),
              child: CustomTextAutoSize(
                text: textAppBar,
                color: AppColors.black,
                fontSize: 18.sp,
                fontFamily: AppFonts.fontMedium,
              ),
            )
          : CustomTextAutoSize(
              text: textAppBar,
              color: AppColors.black,
              fontSize: 18.sp,
              fontFamily: AppFonts.fontMedium,
            ),
      actions: [
        // if (showNotification && (BlocProvider.of<UserCubit>(Get.context!, listen: false).iSUserVisitor != true))
          IconButton(
            onPressed: () {
              // if (Get.currentRoute != ScreenNames.userNotificationScreen) {
              //   goToScreen(screenNames: ScreenNames.userNotificationScreen);
              // }
            },
            icon: SvgPicture.asset(Assets.iconsNotifi, width: 26.w, height: 26.h),
          ),
      ],
    );
  }
}
