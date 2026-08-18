import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../cubits/selectitems_cubit/model/items.dart';
import '../../utility/all_app_words.dart';
import '../../utility/app_theme.dart';
import '../custom_image/custom_image.dart';
import '../image/cutom_cache_image_network.dart';


class CustomTapBar extends StatelessWidget {
  final List<Widget> pageChildren;
  final List<Item> headers;
  final int tapNumber;
  final Color activeColor;
   Color? inactiveColor;
  final List<Function> onTap;

   CustomTapBar({super.key,
    required this.pageChildren,
    required this.headers,
    required this.tapNumber,
    required this.activeColor,
     this.inactiveColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (pageChildren.length == tapNumber && headers.length == tapNumber) {
      return DefaultTabController(
        length: tapNumber,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            toolbarHeight: 50.h,
            backgroundColor: Colors.transparent,
            automaticallyImplyLeading: false,
            elevation: 0,
            flexibleSpace: Column(
              children: [
                TabBar(
                  onTap: (index) {
                    if (onTap.isNotEmpty && index <= onTap.length) {
                      onTap[index]();
                    }
                  },
                  key: const PageStorageKey('key2'),
                  indicator: UnderlineTabIndicator(
                      borderSide: BorderSide(
                        style: BorderStyle.solid,
                        width: 3,
                        color: AppColors.mainColor,
                      ),
                      insets: EdgeInsets.symmetric(horizontal: 18.w)),
                  labelColor: AppColors.mainColor,
                  indicatorColor: AppColors.mainColor,
                  isScrollable: true,
                  labelStyle: TextStyle(
                      color: AppColors.mainColor,
                      fontSize: 18.sp,
                      fontFamily: AppFonts.fontRegular,
                      height: 1),
                  labelPadding: EdgeInsets.symmetric (horizontal: 2.w),
                  unselectedLabelColor: inactiveColor??AppColors.cardColor4,
                  tabs: [
                    for (var j = 0; j < tapNumber; j++)
                      Center(
                          child: Padding(
                            padding: const EdgeInsets.all(7.0),
                            child: Row(
                              children: [
                                CustomCacheImageNetwork(
                                  imageUrl: headers[j].image!,
                                  boxShape: BoxShape.rectangle,
                                  defaultImage: CustomImage(
                                    assetImg: AppImage.sun,
                                    color: AppColors.mainColor,
                                  ),
                                  height: 28.h,
                                  width: 25.w
                                ),
                                Text(
                                  ' ${headers[j].value} ',
                                  textAlign: TextAlign.center,
                                ),

                              ],
                            ),
                          ))
                  ],
                )
              ],
            ),
          ),
          body: TabBarView(
            key: const PageStorageKey('key2'),
            children: [
              for (var i = 0; i < tapNumber; i++) Padding(
                padding:  EdgeInsets.only(top: 6.h),
                child: pageChildren[i],
              ),
            ],
          ),
        ),
      );
    } else {
      return const Text(
        'Header.length must equal numer of page and number of header',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.red,
        ),
      );
    }
  }
}
