import 'package:exp_intern_app/features/services/hours_service/data/models/dynamic_hourly_reservation_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../core/components/button/button.dart';
import '../../../../../../core/components/custom_app_bar/custom_app_bar.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../../core/components/no_found_data/custom_no_found_data.dart';
import '../../../../../../core/components/text/custom_auto_size_text.dart';
import '../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../core/utility/all_app_words.dart';
import '../../../../../../core/utility/app_theme.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../data/models/available_day_with_date_model.dart';
import '../../../data/models/hourly_pricing_model.dart';
import 'components/available_days_list.dart';
import 'components/check_terms.dart';
import 'components/discount_code.dart';
import 'components/package_items.dart';
import 'fixed_package_second_data.dart';

class CreateFixedSecondStep extends StatefulWidget {
  final int? numOfVisit;
  final String? daySelected;
  final String? serviceId;
  final List<AvailableDayWithDateModel>? days;
  final DynamicHourlyReservationModel? availableDaysPost;

  const CreateFixedSecondStep({
    super.key,
    this.numOfVisit,
    this.days,
    this.daySelected,
    this.serviceId,
    this.availableDaysPost,
  });

  @override
  State<CreateFixedSecondStep> createState() => _CreateFixedSecondStepState();
}

class _CreateFixedSecondStepState extends State<CreateFixedSecondStep> {
  FixedPackageSecondData fixedPackageSecondData = FixedPackageSecondData();

  @override
  void initState() {
    fixedPackageSecondData.initData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: CustomAppBar(
            textAppBar: IndivL.ContractDetails_package_details.tr,
            onBackPressed: () {
              BlocProvider.of<DynamicStepCubit>(
                Get.context!,
                listen: false,
              ).backPrev();
            },
          ),
          body: WillPopScope(
            onWillPop: () async {
              BlocProvider.of<DynamicStepCubit>(
                Get.context!,
                listen: false,
              ).backPrev();
              return false;
            },
            child: ListView(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: 20.w,
                    right: 20.w,
                    top: 4.h,
                    bottom: 10.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// PROMOTION CODE
                      DiscountCode(
                        fixedPackageSecondData: fixedPackageSecondData,
                      ),

                      SizedBox(height: 6.h),

                      /// DAYS
                      AvailableDaysList(
                        fixedPackageSecondData: fixedPackageSecondData,
                      ),

                      SizedBox(height: 8.h),

                      /// PACKAGE PRICING
                      BlocConsumer<
                          GenericCubit<HourlyPricingModel?>,
                          GenericState<HourlyPricingModel?>
                      >(
                        bloc:
                        fixedPackageSecondData.getHourlyPricingPackageCubit,
                        listener: (context, state) {},
                        builder: (context, state) {
                          if (state is GenericUpdate) {
                            state.data != null
                                ? fixedPackageSecondData.checkLength(
                              length: state.data!.hourlyPackages.length,
                            )
                                : const SizedBox();

                            return state.data != null
                                ? state.data!.hourlyPackages.isNotEmpty
                                ? Column(
                              children: [
                                Column(
                                  children:
                                  state.data!.hourlyPackages.map((
                                      element,
                                      ) {
                                    return PackageItemsSecondStep(
                                      hourlyPackage: element,
                                      fixedPackageSecondData:
                                      fixedPackageSecondData,
                                      checkPackageClick:
                                      fixedPackageSecondData
                                          .checkPackageClick,
                                    );
                                  }).toList(),
                                ),
                                const SizedBox(height: 8),
                                BlocConsumer<
                                    GenericCubit<bool>,
                                    GenericState<bool>
                                >(
                                  bloc:
                                  fixedPackageSecondData
                                      .checkPackageClick,
                                  listener: (context, state) {},
                                  builder: (context, state) {
                                    if (state is GenericUpdate) {
                                      return state.data!
                                          ? CustomTextAutoSize(
                                        text:
                                        GlobalWords
                                            .pleaseSelectPackage
                                            .tr,
                                        fontSize: 12.sp,
                                        color: AppColors.red,
                                        // fontFamily:
                                         // AppFonts.fontRegular,
                                        maxLines: 1,
                                      )
                                          : const SizedBox();
                                    } else {
                                      return const SizedBox();
                                    }
                                  },
                                ),
                                SizedBox(height: 14.h),
                                CheckTerms(
                                  value:
                                  fixedPackageSecondData
                                      .checkTermsCubit!
                                      .state
                                      .data!,
                                  onChange: (val) {
                                    fixedPackageSecondData
                                        .checkTermsCubit!
                                        .update(data: val);
                                  },
                                  serviceId:
                                  fixedPackageSecondData
                                      .createFixedSecondStep!
                                      .serviceId,
                                ),
                                BlocConsumer<
                                    GenericCubit<bool>,
                                    GenericState<bool>
                                >(
                                  bloc:
                                  fixedPackageSecondData
                                      .checkTermsCubit,
                                  listener: (context, state) {},
                                  builder: (context, state) {
                                    if (state is GenericUpdate) {
                                      return !state.data!
                                          ? Padding(
                                        padding:
                                        EdgeInsetsDirectional.only(
                                          top: 8.h,
                                        ),
                                        child: CustomTextAutoSize(
                                          text:
                                          HourlyTR
                                              .termserrormessage
                                              .tr,
                                          fontSize: 12.sp,
                                          color: AppColors.red,
                                          fontFamily:
                                          AppFonts.fontRegular,
                                          maxLines: 1,
                                        ),
                                      )
                                          : const SizedBox();
                                    } else {
                                      return const SizedBox();
                                    }
                                  },
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 24.h,
                                  ),
                                  child: Row(
                                    children: [
                                      CustomButton(
                                        width: 150.w,
                                        colorFont:
                                        fixedPackageSecondData
                                            .availablePackage
                                            ? AppColors.mainColor
                                            : AppColors.fillColor,
                                        isButtonBorder: true,
                                        borderColor:
                                        fixedPackageSecondData
                                            .availablePackage
                                            ? AppColors.mainColor
                                            : AppColors.fillColor,
                                        text:
                                        HourlyTR.contractVisits.tr,
                                        onPressed: () {
                                          fixedPackageSecondData
                                              .getExpectedVisits();
                                        },
                                      ),
                                      const Spacer(),
                                      CustomButton(
                                        addArrow: true,
                                        width: 128.w,
                                        onPressed:
                                        fixedPackageSecondData
                                            .checkTerms,
                                        text: GlobalWords.next.tr,
                                      ),
                                    ],
                                  ),
                                ),
                                Container(height: 60.h),
                              ],
                            )
                                : const NoFoundData()
                                : const SizedBox();
                          } else {
                            return const SizedBox();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

        ),
        Loader(loading: fixedPackageSecondData.loading),
        Loader(
          loading:
              BlocProvider.of<DynamicStepCubit>(
                Get.context!,
                listen: false,
              ).loading,
        ),
      ],
    );
  }
}
