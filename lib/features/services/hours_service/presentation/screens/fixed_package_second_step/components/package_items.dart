import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../core/components/Text/custom_text.dart';
import '../../../../../../../core/components/text/custom_auto_size_text.dart';
import '../../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../../core/helper/get_rial_span.dart';
import '../../../../../../../core/utility/all_app_words.dart';
import '../../../../../../../core/utility/app_setting.dart';
import '../../../../../../../core/utility/app_theme.dart';
import '../../../../../../../core/utility/enums.dart';
import '../../../../data/models/selected_package_model.dart';
import '../../../data/hourly_global_data.dart';
import '../fixed_package_second_data.dart';

class PackageItemsSecondStep extends StatelessWidget {
  final SelectedPackageModel? hourlyPackage;
  final FixedPackageSecondData? fixedPackageSecondData;
  final GenericCubit<bool>? checkPackageClick;

  const PackageItemsSecondStep({
    Key? key,
    this.hourlyPackage,
    this.fixedPackageSecondData,
    this.checkPackageClick,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (hourlyPackage == null) return const SizedBox();

    return GestureDetector(
      onTap: () {
        if (hourlyPackage?.isAvailable == true) {
          final packages = fixedPackageSecondData
              ?.getHourlyPricingPackageCubit.state.data?.hourlyPackages;

          if (packages != null) {
            for (var item in packages) {
              if (item == hourlyPackage) {
                item.state = true;
                checkPackageClick?.update(data: false);
              } else {
                item.state = false;
              }
            }
            fixedPackageSecondData?.getHourlyPricingPackageCubit.update(
              data: fixedPackageSecondData
                  ?.getHourlyPricingPackageCubit.state.data,
            );
          }
        }
      },
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Stack(
          alignment: AlignmentDirectional.centerEnd,
          children: [
            Container(
              margin: EdgeInsetsDirectional.only(end: 10.w, top: 10.h),
              width: MediaQuery.of(context).size.width,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusDirectional.all(
                   Radius.circular(12)
                  ),
                  border: Border.all(color: AppColors.grey),
                  color: AppColors.grey.withOpacity(.2),
                ),
                child: Row(
                  textDirection:
                  isArabic ? TextDirection.rtl : TextDirection.ltr,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: EdgeInsets.only(
                          bottom: 16.h,
                          top: 25.h,
                          left: 16.w,
                          right: 16.w,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextAutoSize(
                              height: 1.4,
                              maxLines: 1,
                              text: hourlyPackage?.displayName ??
                                  '',
                              color: AppColors.black,
                              // fontFamily: AppFonts.fontMedium,
                              fontSize: 14.sp,
                            ),
                            SizedBox(
                              height: (hourlyPackage?.promotionOfferList != null &&
                                  hourlyPackage!.promotionOfferList!.isNotEmpty)
                                  ? 10.h
                                  : 0,
                            ),

                            if (hourlyPackage?.promotionOfferList != null &&
                                hourlyPackage!.promotionOfferList!.isNotEmpty)
                              Wrap(
                                children: hourlyPackage!.promotionOfferList!
                                    .map((element) {
                                  if (element.promotionDescription == null) {
                                    return const SizedBox();
                                  }
                                  return Container(
                                    padding: EdgeInsets.all(8.sp),
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(12.sp),
                                      color: AppColors.containerColor,
                                    ),
                                    child: GetRialSpan(
                                      inputText:
                                      "${element.promotionDescription} ",
                                    ).buildStyledText(
                                      style: TextStyle(
                                        color: AppColors.white,
                                        fontFamily: AppFonts.fontRegular,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              )
                            else
                              const SizedBox(),

                            SizedBox(height: 10.h),
                            CustomTextAutoSize(
                              text: HourlyTR.priceIncludesDiscountAddedTax.tr,
                              color: AppColors.black,
                              // fontFamily: AppFonts.fontRegular,
                              fontSize: 8.sp,
                            ),
                            SizedBox(
                              height: hourlyGlobalData.packageType !=
                                  PackageType.CreatePackage &&
                                  hourlyPackage?.promotionState != null &&
                                  hourlyPackage?.promotionState!
                                      .promotionStatus ==
                                      3
                                  ? 6.h
                                  : 0,
                            ),
                            hourlyGlobalData.packageType !=
                                PackageType.CreatePackage &&
                                hourlyPackage?.promotionState != null &&
                                hourlyPackage?.promotionState!
                                    .promotionStatus ==
                                    3
                                ? CustomText(
                              maxLines: 2,
                              text: hourlyPackage
                                  ?.promotionState?.promotionName ??
                                  '',
                              color: AppColors.red,
                              fontFamily: AppFonts.fontMedium,
                              fontSize: 6.sp,
                            )
                                : const SizedBox(),
                            SizedBox(
                              height: hourlyGlobalData.packageType !=
                                  PackageType.CreatePackage &&
                                  hourlyPackage?.promotionState != null &&
                                  hourlyPackage?.promotionState!
                                      .promotionStatus ==
                                      3
                                  ? 0
                                  : 9.h,
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                hourlyPackage?.totalPromotionDiscountAmount != null &&
                                    hourlyPackage?.totalPromotionDiscountAmount == 0.0
                                    ? const SizedBox()
                                    : CustomTextAutoSize(
                                  text: hourlyPackage
                                      ?.packagePriceAfterPackageDiscountWithVat
                                      ?.toStringAsFixed(1) ??
                                      '',
                                  color: AppColors.black.withOpacity(.6),
                                  lineThrough: true,
                                  maxLines: 1,
                                  // fontFamily: AppFonts.fontRegular,
                                  fontSize: 11.sp,
                                ),
                                SizedBox(height: 8.h),
                                RichText(
                                  text: TextSpan(
                                    text:
                                    '${hourlyPackage?.finalPrice?.toStringAsFixed(1) ?? "0"} ',
                                    style: TextStyle(
                                      color: AppColors.mainColor,
                                      fontFamily: AppFonts.fontMedium,
                                      fontSize: 16.sp,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: GlobalWords.rial.tr,
                                        style: TextStyle(
                                          color: AppColors.mainColor,
                                          fontSize: 18.sp,
                                          fontFamily: AppFonts.sarFont,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            )

                          ],
                        ),
                      ),
                    ),
                    const Expanded(flex: 1, child: SizedBox()),
                  ],
                ),
              ),
             ),
            // Stack(
            //   alignment: AlignmentDirectional.center,
            //   children: [
            //
            //     // SvgPicture.asset(
            //     //   AppImage.pricce,
            //     //   width: 116.31.w,
            //     //   height: 116.31.w,
            //     // ),
            //     Column(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         hourlyPackage?.totalPromotionDiscountAmount != null &&
            //             hourlyPackage?.totalPromotionDiscountAmount == 0.0
            //             ? const SizedBox()
            //             : CustomTextAutoSize(
            //           text: hourlyPackage
            //               ?.packagePriceAfterPackageDiscountWithVat
            //               ?.toStringAsFixed(1) ??
            //               '',
            //           color: AppColors.black.withOpacity(.6),
            //           lineThrough: true,
            //           maxLines: 1,
            //           fontFamily: AppFonts.fontRegular,
            //           fontSize: 11.sp,
            //         ),
            //         SizedBox(height: 8.h),
            //         RichText(
            //           text: TextSpan(
            //             text:
            //             '${hourlyPackage?.finalPrice?.toStringAsFixed(1) ?? "0"} ',
            //             style: TextStyle(
            //               color: AppColors.mainColor,
            //               fontFamily: AppFonts.fontMedium,
            //               fontSize: 16.sp,
            //             ),
            //             children: [
            //               TextSpan(
            //                 text: GlobalWords.rial.tr,
            //                 style: TextStyle(
            //                   color: AppColors.mainColor,
            //                   fontSize: 18.sp,
            //                   fontFamily: AppFonts.sarFont,
            //                 ),
            //               ),
            //             ],
            //           ),
            //         ),
            //       ],
            //     )
            //   ],
            // )
          ],
        ),
      ),
    );
  }
}