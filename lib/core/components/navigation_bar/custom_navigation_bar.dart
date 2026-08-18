// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import '../../routes/routes.dart';
// import '../../utility/all_app_words.dart';
// import '../../utility/app_theme.dart';
// import '../alert/custom_alert_child.dart';
// import '../text/custom_auto_size_text.dart';
//
// enum MenuState {home, offers, contracts, visits , none }
//
// class MenuApp extends StatelessWidget {
//   final MenuState menuStat;
//
//   const MenuApp(this.menuStat , {super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 100.h,
//       width: double.infinity,
//       padding: EdgeInsetsDirectional.only(start: 16.w, end: 16.w, top: 15.h , bottom: 10.h),
//       decoration: const BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage(AppImage.nav),
//             fit: BoxFit.fill,
//           )),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           Expanded(
//             child: Material(
//               color: Colors.transparent,
//               child: InkWell(
//                 highlightColor: Colors.transparent,
//                 borderRadius: BorderRadius.circular(60.sp),
//                 onTap: () {
//                   if (Get.currentRoute != ScreenNames.introScreen) {
//                     goToScreen(
//                       screenNames: ScreenNames.introScreen,
//                     );
//                   }
//                 },
//                 child: Column(
//                   children: [
//                     SizedBox(
//                       height: 12.h,
//                     ),
//                     SvgPicture.asset(AppImage.intro,
//                         color: MenuState.home == menuStat
//                             ? AppColors.mainColor
//                             : AppColors.inactive,
//                         height: 26.h,
//                         width: 30.w),
//                     SizedBox(
//                       height: 8.h,
//                     ),
//                     CustomTextAutoSize(
//                       text: AppWords.home.tr,
//                       fontSize: 14.sp,
//                       textAlign: TextAlign.center,
//                       fontFamily: AppFonts.fontRegular,
//                       color: MenuState.home == menuStat
//                           ? AppColors.mainColor
//                           : AppColors.inactive,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Material(
//               color: Colors.transparent,
//               child: InkWell(
//                 highlightColor: Colors.transparent,
//                 borderRadius: BorderRadius.circular(60.sp),
//                 onTap: () {
//                   if (BlocProvider.of<UserCubit>(Get.context!,
//                       listen: false)
//                       .iSUserVisitor) {
//                     customAlertChild(
//                         context: context,
//                         title: HourlyTR.dearcustomer.tr,
//                         child: const ReLogin());
//                   } else {
//                     if (Get.currentRoute !=
//                         ScreenNames.contractsScreen) {
//                       goToScreen(
//                         screenNames: ScreenNames.contractsScreen,
//                       );
//                     }
//                   }
//                 },
//                 child: Column(
//                   children: [
//                     SizedBox(
//                       height: 12.h,
//                     ),
//                     SvgPicture.asset(AppImage.contracts,
//                         color: MenuState.contracts == menuStat
//                             ? AppColors.mainColor
//                             : AppColors.inactive,
//                         height: 26.h,
//                         width: 30.w),
//                     SizedBox(
//                       height: 8.h,
//                     ),
//                     CustomTextAutoSize(
//                       text: AppWords.contracts.tr,
//                       fontSize: 14.sp,
//                       textAlign: TextAlign.center,
//                       fontFamily: AppFonts.fontRegular,
//                       color: MenuState.contracts == menuStat
//                           ? AppColors.mainColor
//                           : AppColors.inactive,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(
//             width: 77.w,
//           ),
//           Expanded(
//             child: Material(
//               color: Colors.transparent,
//               child: InkWell(
//                 highlightColor: Colors.transparent,
//                 borderRadius: BorderRadius.circular(60.sp),
//                 onTap: () {
//                   if (BlocProvider.of<UserCubit>(Get.context!,
//                       listen: false)
//                       .iSUserVisitor) {
//                     customAlertChild(
//                         context: context,
//                         title: HourlyTR.dearcustomer.tr,
//                         child: const ReLogin());
//                   } else {
//                     if (Get.currentRoute !=
//                         ScreenNames.hourlyVisitsScreen) {
//                       goToScreen(
//                         screenNames: ScreenNames.hourlyVisitsScreen,
//                       );
//                     }
//                   }
//                 },
//                 child: Column(
//                   children: [
//                     SizedBox(
//                       height: 12.h,
//                     ),
//                     SvgPicture.asset(AppImage.visits,
//                         color: MenuState.visits == menuStat
//                             ? AppColors.mainColor
//                             : AppColors.inactive,
//                         height: 26.h,
//                         width: 30.w),
//                     SizedBox(
//                       height: 8.h,
//                     ),
//                     CustomTextAutoSize(
//                       text: AppWords.visits.tr,
//                       fontSize: 14.sp,
//                       textAlign: TextAlign.center,
//                       fontFamily: AppFonts.fontRegular,
//                       color: MenuState.visits == menuStat
//                           ? AppColors.mainColor
//                           : AppColors.inactive,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: Material(
//               color: Colors.transparent,
//               child: InkWell(
//                 borderRadius: BorderRadius.circular(60.sp),
//                 highlightColor: Colors.transparent,
//                 onTap: () {
//                   if (Get.currentRoute != ScreenNames.offersScreen) {
//                     goToScreen(
//                       screenNames: ScreenNames.offersScreen,
//                     );
//                   }
//                 },
//                 child: Column(
//                   children: [
//                     SizedBox(
//                       height: 12.h,
//                     ),
//                     SvgPicture.asset(AppImage.offers,
//                         color: MenuState.offers == menuStat
//                             ? AppColors.mainColor
//                             : AppColors.inactive,
//                         height: 26.h,
//                         width: 30.w),
//                     SizedBox(
//                       height: 8.h,
//                     ),
//                     CustomTextAutoSize(
//                       text: AppWords.offers.tr,
//                       fontSize: 14.sp,
//                       textAlign: TextAlign.center,
//                       fontFamily: AppFonts.fontRegular,
//                       color: MenuState.offers == menuStat
//                           ? AppColors.mainColor
//                           : AppColors.inactive,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
