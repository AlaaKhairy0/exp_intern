import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../../../core/components/custom_image/custom_image.dart';
import '../../../../../../../core/components/text/custom_auto_size_text.dart';
import '../../../../../../../core/components/text_filed/text_filed_custom.dart';
import '../../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../../core/utility/all_app_words.dart';
import '../../../../../../../core/utility/app_setting.dart';
import '../../../../../../../core/utility/app_theme.dart';
import '../../../../../../../core/utility/enums.dart';
import '../../../../data/models/selected_package_model.dart';
import '../../../data/hourly_global_data.dart';
import '../fixed_package_second_data.dart';

class DiscountCode extends StatelessWidget {
  final FixedPackageSecondData? fixedPackageSecondData;

  const DiscountCode({
    Key? key,
    required this.fixedPackageSecondData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericCubit<PromotionStateModel>,
        GenericState<PromotionStateModel>>(
      bloc: fixedPackageSecondData!.promotionCodeHintCubit,
      builder: (context, data) {
        return Column(
          children: [
            SizedBox(
              height: 10.h,
            ),
            hourlyGlobalData.packageType == PackageType.CreatePackage
                ? Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Focus(
                        focusNode:
                            fixedPackageSecondData!.focusNodeForUnfocussing,
                        child: CustomTextField(
                          // iconData: AppImage.coupon,
                          controller: fixedPackageSecondData!.promotionCode,
                          hint: HourlyTR.discount_code.tr,
                          keyboardType: TextInputType.text,
                          // textFieldVaidType: TextFieldValidatorType.Optional,
                          // iconDataHeight: 18.47.h,
                          // iconDataWidth: 24.63.w,
                          label: HourlyTR.discount_code.tr,
                        ),
                        onFocusChange: (resultNode) {
                          if (!resultNode) {
                            if (fixedPackageSecondData!.allSelected) {
                              if (fixedPackageSecondData!.promotionCode.text !=
                                  fixedPackageSecondData!
                                      .promotionCodeCubit.state.data) {
                                fixedPackageSecondData!.getHourlyPricing(
                                    availableDaysPost: fixedPackageSecondData!
                                        .createFixedSecondStep!
                                        .availableDaysPost!);
                              }
                              fixedPackageSecondData!.promotionCodeCubit.update(
                                  data: fixedPackageSecondData!
                                      .promotionCode.text);
                            }
                          }
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            bottom: 8.0, left: 8, right: 8),
                        child: InkWell(
                          onTap: () {
                            if (fixedPackageSecondData!.allSelected) {
                              if (fixedPackageSecondData!.promotionCode.text !=
                                  fixedPackageSecondData!
                                      .promotionCodeCubit.state.data) {
                                FocusScope.of(context).requestFocus(
                                    fixedPackageSecondData!
                                        .focusNodeForUnfocussing);
                                fixedPackageSecondData!.getHourlyPricing(
                                    availableDaysPost: fixedPackageSecondData!
                                        .createFixedSecondStep!
                                        .availableDaysPost!);
                              }
                              fixedPackageSecondData!.promotionCodeCubit.update(
                                  data: fixedPackageSecondData!
                                      .promotionCode.text);
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: isArabic
                                    ? Border(
                                        right: BorderSide(
                                            color: AppColors.mainColor),
                                      )
                                    : Border(
                                        left: BorderSide(
                                            color: AppColors.mainColor),
                                      )),
                            child: Padding(
                              padding: EdgeInsets.all(8.sp),
                              child: Icon(
                                Icons.check_outlined,
                                size: 24.sp,
                                color: AppColors.mainColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : const SizedBox(),
            BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
                bloc: fixedPackageSecondData!.updateDiscountDescriptionCubit,
                builder: (context, state) {
                  return data.data?.promotionName != null &&
                          fixedPackageSecondData!.promotionCode.text.isNotEmpty
                      ? Container(
                          decoration: BoxDecoration(
                              color: data.data!.promotionStatus == 2
                                  ? AppColors.mainColor
                                  : AppColors.red,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(24.r))),
                          margin: EdgeInsets.only(top: 2.w, bottom: 4.w),
                          padding: EdgeInsets.symmetric(
                              horizontal: 24.w, vertical: 16.w),
                          child: Row(
                            mainAxisAlignment: data.data!.promotionStatus != 2
                                ? MainAxisAlignment.center
                                : MainAxisAlignment.start,
                            children: [
                              data.data!.promotionStatus == 2
                                  ? CustomImage(
                                      assetImg: AppImage.couponGift,
                                      width: 26.w,
                                      height: 27.h,
                                    )
                                  : const SizedBox(),
                              SizedBox(
                                width:
                                    data.data!.promotionStatus != 2 ? 0 : 12.w,
                              ),
                              CustomTextAutoSize(
                                  text: data.data!.promotionName.toString(),
                                  color: AppColors.white,
                                  // fontFamily: AppFonts.fontBold,
                                  fontWeight: AppFonts.w700,
                                  height: 1,
                                  fontSize: 13.sp),
                            ],
                          ),
                        )
                      : const SizedBox();
                }),
          ],
        );
      },
    );
  }
}
