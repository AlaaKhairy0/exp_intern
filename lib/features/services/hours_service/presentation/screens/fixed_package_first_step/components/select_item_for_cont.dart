import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/components/Text/custom_text.dart';
import '../../../../../../../core/cubits/selectitems_cubit/selectitems_cubit.dart';
import '../../../../../../../core/utility/app_setting.dart';
import '../../../../../../../core/utility/app_theme.dart';

class SelectItemForCont extends StatelessWidget {
  final String name;
  final SelectitemsCubit selectitemsCubitTemp;
  final Function add;
  final Function remove;
  final bool? enable;

  const SelectItemForCont(
      {super.key, required this.name,
      required this.add,
      required this.remove,
      required this.selectitemsCubitTemp,
      this.enable = true});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(10.sp),
                  child: CustomText(
                    text: name.toString(),
                    fontSize: 18.sp,
                    // fontFamily: AppFonts.fontRegular,
                    fontWeight: AppFonts.w400,
                    color: enable! ? AppColors.black : AppColors.secondaryColor,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: enable!
                        ? AppColors.fillColor.withOpacity(.9)
                        : AppColors.fillColor.withOpacity(.6),
                    borderRadius: BorderRadius.circular(12.sp),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: add as void Function()?,
                        child: Container(
                            decoration: BoxDecoration(
                              color: enable!
                                  ? AppColors.white.withOpacity(.9)
                                  : AppColors.white.withOpacity(.6),
                              borderRadius: BorderRadius.circular(6.sp),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(8.sp),
                              child: Icon(
                                Icons.add,
                                size: 24.sp,
                                color: enable!
                                    ? AppColors.black
                                    : AppColors.fillColor.withOpacity(.9),
                              ),
                            )),
                      ),
                      Padding(
                        padding:  EdgeInsets.all(10.sp),
                        child: BlocBuilder<SelectitemsCubit, SelectitemsState>(
                          bloc: selectitemsCubitTemp,
                          builder: (context, state) {
                            if (state is SelectItemsSearch ||
                                state is SelectItemsLoad ||
                                state is SelectItemsInitError) {
                              return Text(
                                state.selectedItems != null &&
                                        state.selectedItems!.value != null
                                    ? state.selectedItems!.key!
                                    : name,
                                style: TextStyle(
                                    fontFamily: AppFonts.fontRegular,
                                    fontWeight: AppFonts.w400,
                                    color: enable!
                                        ? AppColors.black
                                        : AppColors.secondaryColor,
                                    fontSize: 16.sp),
                                textAlign:
                                    isArabic ? TextAlign.right : TextAlign.left,
                              );
                            } else {
                              return Text(
                                "0",
                                style: TextStyle(
                                    fontFamily: AppFonts.fontRegular,
                                    fontWeight: AppFonts.w400,
                                    color: enable!
                                        ? AppColors.black
                                        : AppColors.secondaryColor,
                                    fontSize: 16.sp),
                                textAlign:
                                    isArabic ? TextAlign.right : TextAlign.left,
                              );
                            }
                          },
                        ),
                      ),
                      GestureDetector(
                        onTap: remove as void Function()?,
                        child: Container(
                            decoration: BoxDecoration(
                              color: enable!
                                  ? AppColors.white.withOpacity(.9)
                                  : AppColors.white.withOpacity(.6),
                              borderRadius: BorderRadius.circular(6.sp),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(8.sp),
                              child: Icon(
                                Icons.remove,
                                size: 24.sp,
                                color: enable!
                                    ? AppColors.black
                                    : AppColors.fillColor.withOpacity(.9),
                              ),
                            )),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          BlocBuilder<SelectitemsCubit, SelectitemsState>(
            bloc: selectitemsCubitTemp,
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
                  child: CustomText(
                    text: state.errorText!,
                    fontSize: 12.sp,
                    fontFamily: AppFonts.fontRegular,
                    fontWeight: AppFonts.w400,
                    color: AppColors.red,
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
