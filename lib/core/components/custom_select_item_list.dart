import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/selectitems_cubit/selectitems_cubit.dart';
import '../utility/all_app_words.dart';
import '../utility/app_setting.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utility/app_theme.dart';
import 'Text/custom_text.dart';
import 'custom_image/custom_image.dart';

class SelectItemList extends StatelessWidget {
  final String name;
  final SelectitemsCubit selectItemsCubitTemp;
  final Function onTap;
  final bool? enable;

  const SelectItemList({super.key,
      required this.name,
      required this.onTap,
      required this.selectItemsCubitTemp,
      this.enable = true});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap(name);
      },
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding:  EdgeInsets.symmetric(vertical: 6.h,horizontal: 6.w),
                  decoration: BoxDecoration(
                    color: enable!
                        ? AppColors.fillColorBackGround
                        : AppColors.grey,
                    borderRadius: BorderRadius.circular(16.sp),
                    border: Border.all(
                      width: 1,
                      color: AppColors.fillColorBorder
                    )
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(
                              top: 10.h, bottom: 10.h, start: 6.w, end: 10.w),
                          child:
                              BlocBuilder<SelectitemsCubit, SelectitemsState>(
                            bloc: selectItemsCubitTemp,
                            builder: (context, state) {
                              if (state is SelectItemsSearch ||
                                  state is SelectItemsLoad ||
                                  state is SelectItemsInitError) {
                                return Text(
                                  state.selectedItems != null &&
                                          state.selectedItems!.value != null
                                      ? state.selectedItems!.value!
                                      : name.toString(),
                                  style: TextStyle(
                                      fontFamily: AppFonts.fontRegular,
                                      color:
                                      AppColors.black.withOpacity(.7),
                                      fontSize: 16.sp),
                                  textAlign: isArabic
                                      ? TextAlign.right
                                      : TextAlign.left,
                                );
                              } else {
                                return Text(
                                  name.toString(),
                                  style: TextStyle(
                                      fontFamily: AppFonts.fontRegular,
                                      color:
                                      AppColors.black.withOpacity(.7),
                                      fontSize: 16.sp),
                                  textAlign: isArabic
                                      ? TextAlign.right
                                      : TextAlign.left,
                                );
                              }
                            },
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 0,
                        child: Padding(
                          padding: EdgeInsets.all(8.0.h),
                          child: Icon(Icons.arrow_drop_down_outlined),
                          // CustomImage(
                          //   assetImg: AppImage.arrowDown,
                          //   width: 18.w,
                          //   height: 10.h,
                          //   color: AppColors.black.withOpacity(.7),
                          // ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          BlocBuilder<SelectitemsCubit, SelectitemsState>(
            bloc: selectItemsCubitTemp,
            buildWhen: (previous, current) {
              if ((previous is SelectItemsError &&
                      current is SelectItemsLoad) ||
                  current is SelectItemsSearch) {
                return true;
              } else if (current is SelectItemsError) {
                return true;
              } else {
                return false;
              }
            },
            builder: (context, state) {
              if (state is SelectItemsError || state is SelectItemsLoad) {
                return Align(
                  alignment:
                      isArabic ? Alignment.center : Alignment.center,
                  child: Padding(
                    padding:  EdgeInsetsDirectional.only(
                      top: 8.h
                    ),
                    child: CustomText(
                      text: state.errorText.toString(),
                      fontSize: 12.sp,
                      fontFamily: AppFonts.fontRegular,
                      color: AppColors.red,
                    ),
                  ),
                );
              } else {
                return const SizedBox();
              }
            },
          ),
        ],
      ),
    );
  }
}
