import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../core/components/Text/custom_text.dart';
import '../../../../../../core/components/button/button.dart';
import '../../../../../../core/components/custom_app_bar/custom_app_bar.dart';
import '../../../../../../core/components/custom_select_item_list_with_icon.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../core/utility/all_app_words.dart';
import '../../../../../../core/utility/app_theme.dart';
import '../../../../../../core/utility/enums.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../data/models/selected_package_model.dart';
import '../../data/hourly_global_data.dart';
import '../../widgets/fixed_package_card.dart';
import 'fixed_packages_data.dart';

class FixedPackageScreen extends StatefulWidget {
  const FixedPackageScreen({super.key});

  @override
  State<FixedPackageScreen> createState() => _FixedPackageScreenState();
}

class _FixedPackageScreenState extends State<FixedPackageScreen> {
  final FixedPackagesData fixedPackageData = FixedPackagesData();

  @override
  void initState() {
    super.initState();
    fixedPackageData.initData();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: CustomAppBar(
            textAppBar: HourlyTR.fixedpackage.tr,
            onBackPressed: () {
              BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
                  .backPrev();
            },
          ),
          body: WillPopScope(
            onWillPop: () async {
              BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
                  .backPrev();
              return false;
            },
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.sp),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: SelectItemListWithIcon(
                          img: SizedBox(),
                          name: IndivNationalityL.choose.tr,
                          onTap: fixedPackageData.getNationalityDialog,
                          selectItemsCubitTemp:
                          fixedPackageData.getNationalityCubit,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: SelectItemListWithIcon(
                          img: SizedBox(),
                          // SvgPicture.asset(
                          //   AppImage.defaultShift,
                          //   height: 27.h,
                          //   width: 27.w,
                          // ),
                          name: IndivNationalityL.period.tr,
                          onTap: fixedPackageData.getPeriodDialog,
                          selectItemsCubitTemp: fixedPackageData.getPeriodCubit,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.h),
                Expanded(
                  child: BlocBuilder<
                      GenericCubit<List<SelectedPackageModel>>,
                      GenericState<List<SelectedPackageModel>>>(
                    bloc: fixedPackageData.getPackageCubit,
                    builder: (context, state) {
                      if (state is GenericUpdate && state.data != null) {
                        final packagesList = state.data!;

                        if (packagesList.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.sp),
                              child: Text(
                                AppHourlyWords.noMatchingPackagesAvailable.tr,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          );
                        }

                        dynamic jsonProperties;
                        if (fixedPackageData
                            .tempSelectedHourlyPricing?.packageProperties !=
                            null) {
                          try {
                            jsonProperties = jsonDecode(
                              fixedPackageData
                                  .tempSelectedHourlyPricing!.packageProperties!
                                  .toString(),
                            );
                          } catch (_) {}
                        }

                        return ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          itemCount: packagesList.length,
                          itemBuilder: (context, index) {
                            final packageItem = packagesList[index];
                            return FixedPackageCard(
                              package: packageItem,
                              jsonPackageProperties: jsonProperties,
                              isInitiallyExpanded: false,
                              onTap: () {
                                fixedPackageData.drawPackage(
                                  selectedPackage: packageItem,
                                  promotionCode: null,
                                  serviceId: fixedPackageData.serviceId,
                                  packageId: null,
                                );
                              },
                            );
                          },
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                ),
                SizedBox(height: 14.h),
                BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
                  bloc: fixedPackageData
                      .checkDesignYourOwnPricingAvailableCubit,
                  builder: (context, state) {
                    if (state is GenericUpdate && state.data == true) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(
                              text: HourlyTR.didntFindOfferSuits.tr,
                              color: AppColors.black,
                              fontSize: 16.sp,
                            ),
                            SizedBox(width: 16.w),
                            CustomButton(
                              width: 152.w,
                              fontSize: 20.sp,
                              text: HourlyTR.createyourpackage.tr,
                              onPressed: () {
                                hourlyGlobalData.packageType =
                                    PackageType.CreatePackage;
                                fixedPackageData.drawPackage(
                                  selectedPackage: null,
                                  promotionCode: null,
                                  serviceId: fixedPackageData.serviceId,
                                  packageId: null,
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
                SizedBox(height: 70.h),
              ],
            ),
          ),
        ),
        Loader(loading: fixedPackageData.loading),
        Loader(
          loading: BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
              .loading,
        ),
      ],
    );
  }
}