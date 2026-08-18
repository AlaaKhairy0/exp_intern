import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utility/app_theme.dart';

class TapBarHeaderItem extends StatelessWidget {
  final TabController tabController;
  final List<String> tabsTitle;
  final EdgeInsetsGeometry? padding;
  final bool isScrollable;
  final double? fontSizeHeader;

  const TapBarHeaderItem(
      {Key? key,
      required this.tabController,
      required this.tabsTitle,
      this.isScrollable = false,
      this.fontSizeHeader,
      this.padding})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TabBar(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 40.w),
      unselectedLabelColor: AppColors.black,
      unselectedLabelStyle: TextStyle(
        fontSize: fontSizeHeader ?? 16.sp,
        fontFamily: AppFonts.fontMedium,
      ),
      indicator: BoxDecoration(color: AppColors.mainColor.withOpacity(.9), borderRadius: BorderRadius.circular(25.sp)),
      isScrollable: isScrollable,
      controller: tabController,
      mouseCursor: MouseCursor.uncontrolled,
      indicatorSize: TabBarIndicatorSize.tab,
      labelStyle: TextStyle(
        fontSize: fontSizeHeader ?? 16.sp,
        color: AppColors.mainColor,
        fontFamily: AppFonts.fontMedium,
      ),
      labelColor: AppColors.white,
      tabs: <Widget>[
        for (int i = 0; i < tabsTitle.length; i++)
          Tab(
            text: tabsTitle[i],
          ),
      ],
    );
  }
}
