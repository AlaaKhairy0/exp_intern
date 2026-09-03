import 'dart:convert';

import 'package:exp_intern_app/features/resource_group/domain/repo/resource_group_repo.dart';
import 'package:exp_intern_app/features/services/hours_service/domain/repo/hourly_contract_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../../../../core/components/alert/custom_alert_select_item.dart';
import '../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../core/cubits/loading_cubit/loading_cubit.dart';
import '../../../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../../../core/cubits/selectitems_cubit/selectitems_cubit.dart';
import '../../../../../../core/di/injection.dart';
import '../../../../../../core/models/editable_visible_properties.dart';
import '../../../../../../core/utility/all_app_words.dart';
import '../../../../../../core/utility/enums.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../data/models/fixed_packages_model.dart';
import '../../../data/models/selected_package_model.dart';
import '../../data/hourly_global_data.dart';
import '../fixed_package_first_step/fixed_package_first_step_screen.dart';

class FixedPackagesData{
  String? serviceId;
  List<Item> serviceShiftsList = [];
  List<Item> nationalityList = [];
  Map<String, dynamic>? packageProperties;
  FixedPackagesModel? tempSelectedHourlyPricing;
  final Loading loading = Loading();
  EditableVisibleProperties? editableVisibleProperties = EditableVisibleProperties();
  final HourlyContractRepo _hourlyContractRepo = instance<HourlyContractRepo>();
  final ResourceGroupRepo _resourceGroupRepo = instance<ResourceGroupRepo>();

  GenericCubit<bool> checkDesignYourOwnPricingAvailableCubit = GenericCubit(data: false);
  GenericCubit<List<SelectedPackageModel>>? getPackageCubit = GenericCubit(data: []);
  final SelectitemsCubit getNationalityCubit =
  SelectitemsCubit(errorText: HourlyTR.field_required.tr);
  final SelectitemsCubit getPeriodCubit =
  SelectitemsCubit(errorText: HourlyTR.field_required.tr);

  initData() async {
    serviceId = hourlyGlobalData.serviceId;
    hourlyGlobalData.packageType = PackageType.FixedPackage;
    loading.show;
    checkDesignYourOwnPricingAvailableCubit.update(
        data: await _hourlyContractRepo.isDesignYourOwnPricingAvailable());
    serviceShiftsList = (await _hourlyContractRepo.getShifts(serviceId: serviceId!))!;
    // if(serviceShiftsList.isNotEmpty) {
    //   getPeriodCubit.selectItems(serviceShiftsList[0]);
    // }
    nationalityList = (await _resourceGroupRepo.getResourceGroupsByService(serviceId: serviceId!))!;
    tempSelectedHourlyPricing = await _hourlyContractRepo.getFixedPackages(
        stepId: BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '');
    await getFilterPackages();
    loading.hide;
  }

  getNationalityDialog(String displayName) {
    getNationalityCubit.loadData(nationalityList);
    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: getNationalityCubit,
      afterSelectItem: (Item item) {
        getFilterPackages();
      },
    );
  }

  getPeriodDialog(String displayName) {
    getPeriodCubit.loadData(serviceShiftsList);
    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: getPeriodCubit,
      afterSelectItem: (Item item) {
        getFilterPackages();
      },
    );
  }

  getFilterPackages() async {
    if (tempSelectedHourlyPricing != null) {
      try {
        packageProperties = jsonDecode(tempSelectedHourlyPricing!.packageProperties!.toString());
      } catch (_) {}
      List<SelectedPackageModel> packageList = [];
      packageList = tempSelectedHourlyPricing!.selectedPackages!.where((element) {
        return ((getNationalityCubit.state.selectedItems != null
            ? element.resourceGroupId == getNationalityCubit.state.selectedItems?.key
            : true) &&
            (getPeriodCubit.state.selectedItems != null
                ? element.visitShift.toString() == getPeriodCubit.state.selectedItems?.key
                : true));
      }).toList();

      getPackageCubit!.update(data: packageList);
    } else {
      getPackageCubit!.update(data: []);
    }
  }

  drawPackage({SelectedPackageModel? selectedPackage, String? promotionCode, String? serviceId, String? packageId}) async {
      if (hourlyGlobalData.packageType == PackageType.FixedPackage) {
        loading.show;
        editableVisibleProperties = await _hourlyContractRepo.getEditableVisibleProperties();
        loading.hide;
      }

      hourlyGlobalData.createFixedFirstStep = CreateFixedFirstStep(
        selectedPackage: selectedPackage,
        packageId: packageId,
        serviceId: serviceId,
        promotionCode: promotionCode,
        editableVisibleProperties: editableVisibleProperties,
      );

      if (hourlyGlobalData.packageType == PackageType.FixedPackage) {
        await BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
            .selectFixedHourlyPackage(selectedPricingId: selectedPackage!.selectedHourlyPricingId!);
      } else if (hourlyGlobalData.packageType == PackageType.CreatePackage) {
        BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).getAlternativeStep(
            actionName: BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm!.name,
            serviceType: ServiceType.hourlyServiceType);
      }

  }
}