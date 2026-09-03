import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';
import '../../../../../../../core/components/Text/custom_text.dart';
import '../../../../../../../core/components/text/custom_auto_size_text.dart';
import '../../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../../core/helper/calender_date_custom_day/calender_day_custom_day.dart';
import '../../../../../../../core/helper/calender_date_custom_day/model/day_custom.dart';
import '../../../../../../../core/utility/all_app_words.dart';
import '../../../../../../../core/utility/app_setting.dart';
import '../../../../../../../core/utility/app_theme.dart';
import '../../../../data/models/visit_number_select_message.dart';
import '../fixed_package_second_data.dart';

class AvailableDaysList extends StatelessWidget {
  final FixedPackageSecondData fixedPackageSecondData;
  const AvailableDaysList({Key? key, required this.fixedPackageSecondData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BlocConsumer<GenericCubit<List<DayCustom>>,
                GenericState<List<DayCustom>>>(
            bloc: fixedPackageSecondData.getDayCustomCubit,
            listener: (context, state) {
              if (fixedPackageSecondData.allSelected) {
                fixedPackageSecondData.promotionCode.text = "";
                fixedPackageSecondData.updateDiscountDescriptionCubit
                    .update(data: false);
                fixedPackageSecondData.getHourlyPricing(
                    availableDaysPost: fixedPackageSecondData
                        .createFixedSecondStep!.availableDaysPost!);
              } else {
                fixedPackageSecondData.promotionCode.text = "";
                fixedPackageSecondData.promotionCodeCubit.update(data: '');
                fixedPackageSecondData.updateDiscountDescriptionCubit
                    .update(data: false);
                fixedPackageSecondData.cleanHourlyPricingState();
              }
            },
            builder: (context, state) {
              if (state is GenericUpdate) {
                return Container(
                  padding:
                      EdgeInsets.symmetric(vertical: 12.h, horizontal: 18.w),
                  decoration: BoxDecoration(
                      color: AppColors.fillColorBackGround,
                      borderRadius: BorderRadius.circular(16.sp),
                      border: Border.all(
                          width: 1, color: AppColors.fillColorBorder)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: CustomText(
                              text: HourlyTR.selecprefereddate.tr,
                              fontSize: 12.sp,
                              fontFamily: AppFonts.fontRegular,
                              color: AppColors.black,
                            ),
                          ),
                          CustomText(
                            text: VisitNumberSelectMessage()
                                .getVisitNumberSelectMessage(
                                    fixedPackageSecondData
                                        .createFixedSecondStep!.numOfVisit
                                        .toString())!,
                            fontSize: 14.sp,
                            // fontFamily: AppFonts.fontMedium,
                            color: AppColors.mainColor,
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: state.data!.map((dayCustom) {
                            return GestureDetector(
                              onTap: () {
                                fixedPackageSecondData.hintMessageCubit
                                    .update(data: false);
                                if (fixedPackageSecondData.allSelected &&
                                    !dayCustom.state) {
                                } else {
                                  fixedPackageSecondData.updateDayState(
                                      dayCustom: dayCustom);
                                }
                                if (dayCustom.state) {
                                  fixedPackageSecondData.selectedAvailableDay
                                      .add(dayCustom);
                                } else {
                                  fixedPackageSecondData.selectedAvailableDay
                                      .remove(dayCustom);
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                margin: const EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 4),
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: .1,
                                      blurRadius: 3,
                                    ),
                                  ],
                                  color: dayCustom.state
                                      ? AppColors.mainColor
                                      : Colors.white,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(25.sp)),
                                  // border: dayCustom.state ? null : Border.all(color: AppColors.secondaryColor,width: 1.2),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Icon(
                                    //   Icons.check,
                                    //   size: 26.sp,
                                    //   color: dayCustom.state ? AppColors.white : AppColors.secondaryColor,
                                    // ),
                                    // SizedBox(width: 4.w,),
                                    Padding(
                                      padding: EdgeInsets.all(1.sp),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          CustomText(
                                              height: 1.5,
                                              text: isArabic
                                                  ? dayCustom.nameAR!
                                                  : dayCustom.nameEN!,
                                              color: !dayCustom.state
                                                  ? AppColors.black
                                                  : Colors.white,
                                              fontSize: 14.sp,
                                              fontFamily: AppFonts.fontRegular),
                                          CustomText(
                                              text: DaysManger
                                                  .getDayFormatedString(
                                                      dayCustom.date!),
                                              color: !dayCustom.state
                                                  ? AppColors.black
                                                  : Colors.white,
                                              height: 1.5,
                                              fontSize: 14.sp,
                                              fontFamily: AppFonts.fontRegular),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 4.w,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList()),
                    ],
                  ),
                );
              } else {
                return const SizedBox();
              }
            }),
        BlocConsumer<GenericCubit<bool>, GenericState<bool>>(
            bloc: fixedPackageSecondData.hintMessageCubit,
            listener: (context, state) {},
            builder: (context, state) {
              return state.data!
                  ? Container(
                      padding: EdgeInsets.only(top: 6.h),
                      child: CustomTextAutoSize(
                        text: AppWords.unselectedHint.tr,
                        fontSize: 12.sp,
                        fontFamily: AppFonts.fontRegular,
                        color: AppColors.red,
                      ),
                    )
                  : const SizedBox();
            })
      ],
    );
  }
}
