import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/selectitems_cubit/selectitems_cubit.dart';
import '../utility/all_app_words.dart';
import '../utility/app_setting.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utility/app_theme.dart';
import 'Text/custom_text.dart';
import 'custom_image/custom_image.dart';
import 'image/cutom_cache_image_network.dart';

class SelectItemListWithIcon extends StatelessWidget {
  final String name;
  final Widget img;
  final SelectitemsCubit selectItemsCubitTemp;
  final Function onTap;
  final bool? enable;

  const SelectItemListWithIcon({super.key,
    required this.name,
    required this.img,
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
          Container(
            padding:  EdgeInsets.symmetric(horizontal: 4.w),
            decoration: BoxDecoration(
                color: enable!
                    ? AppColors.fillColorSelect.withOpacity(.7)
                    : AppColors.fillColorSelect.withOpacity(.7),
                borderRadius: BorderRadius.circular(20.sp),

            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: 6.h, bottom: 6.h, left: 15.w, right: 15.w),
                    child:
                    BlocBuilder<SelectitemsCubit, SelectitemsState>(
                      bloc: selectItemsCubitTemp,
                      builder: (context, state) {
                        print("---------------");
                        print(state);
                        if (state is SelectItemsSearch ||
                            state is SelectItemsLoad ||
                            state is SelectItemsInitError) {
                          return Row(
                            children: [
                              state.selectedItems != null && state.selectedItems!.image != null
                                ? CustomCacheImageNetwork(
                                  defaultImage: img,
                                height: 27.h,
                                width: 27.w,
                                imageUrl: state.selectedItems!.image!,
                                boxShape: BoxShape.rectangle,
                              ) : img,
                              SizedBox(width: 8.w,),
                              Expanded(
                                child: Text(
                                  state.selectedItems != null &&
                                      state.selectedItems!.value != null
                                      ? state.selectedItems!.value!
                                      : name.toString(),
                                  style: TextStyle(
                                      fontWeight: AppFonts.w700,
                                      fontFamily: AppFonts.fontMedium,
                                      color: AppColors.black.withOpacity(.7),
                                      fontSize: 12.sp),
                                  maxLines: 2,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          );
                        } else {
                          return Row(
                            children: [
                              img,
                              SizedBox(width: 8.w,),
                              Expanded(
                                child: Text(
                                  name.toString(),
                                  maxLines: 2,
                                  style: TextStyle(
                                      fontWeight: AppFonts.w700,
                                      fontFamily: AppFonts.fontMedium,
                                      color:
                                      AppColors.black.withOpacity(.7),
                                      fontSize: 12.sp),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          );
                        }
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0.h),
                  child: CustomImage(
                    assetImg: AppImage.arrowDown,
                    width: 15.w,
                    height: 8.h,
                    color: AppColors.black.withOpacity(.7),
                  ),
                ),
              ],
            ),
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
                  isArabic ? Alignment.centerLeft : Alignment.centerRight,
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
