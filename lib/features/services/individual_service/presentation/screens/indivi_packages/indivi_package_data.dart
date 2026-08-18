import 'package:exp_intern_app/core/cubits/loading_cubit/loading_cubit.dart';
import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';
import 'package:exp_intern_app/core/cubits/selectitems_cubit/selectitems_cubit.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../core/di/injection.dart';
import '../../../data/models/individual_packages_model.dart';
import '../../../domain/repo/individual_contract_repo.dart';
import '../data/indiv_global_data.dart';

class IndiviPackagesData {
  final Loading loading = Loading();
  List<Item>? resourceGroupList = [];
  final SelectitemsCubit resourceGroupCubit = SelectitemsCubit();
  final IndividualContractRepo _repo = instance<IndividualContractRepo>();
  final TextEditingController promotionCodeController = TextEditingController();
  GenericCubit<String> promotionCodeCubit = GenericCubit(data: '');
  GenericCubit<IndividualPackagesModel> getIndividualPricingCubit =
      GenericCubit();

  Future<void> initData() async {
    loading.show;
    final resourceGroup = await _repo.getAvailableResourceGroup();

    resourceGroup.fold(
      (failure) {
        print('Error fetching Resource Groups: ${failure.message}');
      },
      (resourceGroupList) {
        this.resourceGroupList = resourceGroupList;
        resourceGroupCubit.loadData(resourceGroupList);
        if (resourceGroupList.isNotEmpty) {
          final firstItem = resourceGroupList.first;

          indivGlobalData.nationalityId = firstItem.key;

          resourceGroupCubit.selectItems(firstItem);
        }
      },
    );
    await getPricing();
    loading.hide;
  }

  Future<void> getPricing() async {
    loading.show;

    final code = promotionCodeController.text.trim();
    final String? promotionCode = code.isNotEmpty ? code : null;

    final pricing = await _repo.getIndividualPricing(
      resourceGroupId: indivGlobalData.nationalityId,
      professionGroupId: indivGlobalData.professionId,
      promotionCode: promotionCode,
    );
    loading.hide;

    pricing.fold(
          (failure) {
        print('Error fetching Pricing: ${failure.message}');
      },
          (pricingList) {
        final hasPackages = pricingList.packages.isNotEmpty;
        final isCouponApplied = promotionCode != null;
        if (hasPackages) {
          getIndividualPricingCubit.update(data: pricingList);
          promotionCodeCubit.update(
            data: pricingList.promotionDescription ?? '',
          );
        }
        else if (isCouponApplied) {
          promotionCodeCubit.update(
            data: pricingList.promotionDescription ?? 'الكوبون غير صالح',
          );
        }
        else {
          getIndividualPricingCubit.update(data: pricingList);
          promotionCodeCubit.update(data: '');
        }
      },
    );
  }
  void resetPromotionCode() {
    promotionCodeController.clear();
    promotionCodeCubit.update(data: '');
  }
}
