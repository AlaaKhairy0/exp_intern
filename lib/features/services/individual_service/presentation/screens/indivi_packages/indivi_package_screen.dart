import 'dart:convert';

import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/select_package_post.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../../core/helper/local_storage_helper.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../../hours_service/presentation/widgets/coupon_section.dart';
import '../../../data/models/individual_packages_model.dart';
import '../data/indiv_global_data.dart';
import 'components/indivi_package_card.dart';
import 'components/nationality_section.dart';
import 'indivi_package_data.dart';

class IndiviSelectPackageScreen extends StatefulWidget {
  const IndiviSelectPackageScreen({super.key});

  @override
  State<IndiviSelectPackageScreen> createState() =>
      _IndiviSelectPackageScreenState();
}

class _IndiviSelectPackageScreenState extends State<IndiviSelectPackageScreen> {
  final IndiviPackagesData indiviPackagesData = IndiviPackagesData();

  @override
  void initState() {
    super.initState();
    indiviPackagesData.initData();
  }

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text('اختيار الباقة', style: context.textTheme.titleLarge),
            centerTitle: true,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // NationalitiesSection(
                  //   cubit: indiviPackagesData.resourceGroupCubit,
                  //   onSelect: (item) {
                  //     indivGlobalData.nationalityId = item.key;
                  //     indiviPackagesData.resetPromotionCode();
                  //     indiviPackagesData.getPricing();
                  //   },
                  // ),

                  // context.verticalSpace(16),

                  // BlocBuilder<GenericCubit<String>, GenericState<String>>(
                  //   bloc: indiviPackagesData.promotionCodeCubit,
                  //   builder: (context, state) {
                  //     return CouponSection(
                  //       controller: indiviPackagesData.promotionCodeController,
                  //       onApplyCoupon: () {
                  //         indiviPackagesData.getPricing();
                  //       },
                  //       promotionDescription: state.data,
                  //     );
                  //   },
                  // ),

                  context.verticalSpace(16),

                  BlocBuilder<
                    GenericCubit<IndividualPackagesModel>,
                    GenericState<IndividualPackagesModel>
                  >(
                    bloc: indiviPackagesData.getIndividualPricingCubit,
                    builder: (context, state) {
                      if (state is GenericUpdate) {
                        final fixedPackagesData = state.data;
                        final packagesList = fixedPackagesData?.packages;

                        if (packagesList == null || packagesList.isEmpty) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('لا توجد باقات متاحة حالياً'),
                            ),
                          );
                        }

                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: packagesList.length,
                          itemBuilder: (context, index) {
                            final packageItem = packagesList[index];

                            return IndiviPackageCard(
                              package: packageItem,
                              jsonPackageProperties:
                                  jsonDecode(fixedPackagesData?.packageProperties??''),
                              isInitiallyExpanded: false,
                              onTap: () async {
                                dynamicStepCubit.selectPackage(
                                  selectPackagePost: SelectPackagePost(
                                    pricingId: packageItem.id,
                                    contactId: await LocalStorage.getCrmUserId(),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        Loader(loading: indiviPackagesData.loading),
        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }
}
