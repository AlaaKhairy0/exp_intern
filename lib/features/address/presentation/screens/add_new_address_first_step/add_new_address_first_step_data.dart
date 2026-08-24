import 'package:exp_intern_app/core/constants/services_types.dart';
import 'package:exp_intern_app/core/cubits/loading_cubit/loading_cubit.dart';
import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';
import 'package:exp_intern_app/core/cubits/selectitems_cubit/selectitems_cubit.dart';
import 'package:exp_intern_app/core/di/injection.dart';
import 'package:exp_intern_app/features/address/domain/repo/addresses_repo.dart';
import 'package:exp_intern_app/features/dynamic_steps/cubit/dynamic_step_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../core/local_storage/local_storage.dart';
import '../../../../../core/utils/custom_select_item_validator.dart';
import '../../../../../core/utils/map_helper.dart';
import '../../../../../core/widgets/custom_alert_select_item.dart';
import '../../../data/models/saved_address_post.dart';

class SavedAddressAddStepOneData {
  final formKey = GlobalKey<FormState>();

  TextEditingController houseNumber = TextEditingController();
  TextEditingController apartmentNumber = TextEditingController();
  TextEditingController houseNotes = TextEditingController();
  int groupValue = 1;

  SelectitemsCubit cityCubit = SelectitemsCubit();
  SelectitemsCubit districtCubit = SelectitemsCubit();
  SelectitemsCubit houseTypeCubit = SelectitemsCubit();
  SelectitemsCubit floorNumberCubit = SelectitemsCubit();

  List<Item> citiesList = [];
  List<Item> districtsList = [];
  List<Item> houseFloorsList = [];
  List<Item> houseTypesList = [];
  List<String> polygonArray = [];

  final Loading loading = Loading();
  final ValueNotifier<bool> isVilaSelected = ValueNotifier(true);
  SaveAddressPost saveAddressPost = SaveAddressPost();
  Set<Polygon> polygonData = {};

  final AddressesRepo _repo = instance<AddressesRepo>();

  Future<void> initData() async {
    polygonArray = [];
    loading.show;

    String? serviceId;
    final dynamicStepCubit = BlocProvider.of<DynamicStepCubit>(
      Get.context!,
      listen: false,
    );

    if (dynamicStepCubit.serviceType == ServicesTypes.hoursService.toString()) {
      // serviceId = hourlyGlobalData.serviceId;
    } else {
      serviceId = null;
    }

    final citiesRes = await _repo.getCities(serviceId: serviceId);
    citiesRes.fold((f) {}, (cities) {
      citiesList = cities;
    });

    final houseTypesRes = await _repo.getHouseTypes();
    houseTypesRes.fold((f) {}, (houseTypes) {
      houseTypesList = houseTypes;
    });

    final houseFloorsRes = await _repo.getHousingFloors();
    houseFloorsRes.fold((f) {}, (floors) => houseFloorsList = floors);

    loading.hide;
  }

  void cityDialog(String displayName) {
    cityCubit.loadData(citiesList);
    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: cityCubit,
      afterSelectItem: (Item item) async {
        String? serviceId;
        final currentServiceType = BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).serviceType;

        if (currentServiceType == ServicesTypes.hoursService.toString()) {
          // serviceId = hourlyGlobalData.serviceId;
          loading.show;
          final result = await _repo.checkCityAvailability(
            cityId: item.key,
            serviceType: currentServiceType,
            hourlyServiceId: serviceId,
          );
          loading.hide;

          result.fold((f) {}, (available) {
            if (available) {
              getDistrict(cityId: item.key);
            } else {
              cityCubit.reset();
              districtsList = [];
              districtCubit.reset();
            }
          });
        } else if (currentServiceType ==
            ServicesTypes.individualService.toString()) {
          serviceId = null;
          loading.show;
          final result = await _repo.checkCityAvailability(
            cityId: item.key,
            serviceType: currentServiceType,
            hourlyServiceId: serviceId,
          );
          loading.hide;

          result.fold((f) {}, (available) {
            if (available) {
              getDistrict(cityId: item.key);
            } else {
              cityCubit.reset();
              districtsList = [];
              districtCubit.reset();
            }
          });
        } else {
          getDistrict(cityId: item.key);
        }
      },
    );
  }

  Future<void> getDistrict({String? cityId}) async {
    String? serviceId;
    final currentServiceType = BlocProvider.of<DynamicStepCubit>(
      Get.context!,
      listen: false,
    ).serviceType;

    if (currentServiceType == ServicesTypes.hoursService.toString()) {
      // serviceId = hourlyGlobalData.serviceId;
    } else {
      serviceId = null;
    }

    loading.show;
    final result = await _repo.getDistricts(
      cityId: cityId,
      serviceId: serviceId,
    );
    result.fold((f) {}, (districts) {
      districtsList = districts;
    });
    loading.hide;
  }

  void districtDialog(String displayName) {
    districtCubit.loadData(districtsList);
    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: districtCubit,
      afterSelectItem: (Item item) async {
        loading.show;

        String? serviceId;
        final currentServiceType = BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).serviceType;

        if (currentServiceType == ServicesTypes.hoursService.toString()) {
          // serviceId = hourlyGlobalData.serviceId;
          // final isDistrictAvailable = await _repo.checkDistrictAvailability(districtId: item.key, serviceId: serviceId);
          // if (!isDistrictAvailable) districtCubit.reset();
        }
        loading.hide;
      },
    );
  }

  void houseTypeDialog(String displayName) {
    houseTypeCubit.loadData(houseTypesList);
    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: houseTypeCubit,
      afterSelectItem: (Item item) {
        if (item.key == "1") {
          isVilaSelected.value = false;
        } else {
          isVilaSelected.value = true;
        }
      },
    );
  }

  void floorNumberDialog(String displayName) {
    floorNumberCubit.loadData(houseFloorsList);
    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: floorNumberCubit,
      afterSelectItem: (Item item) {},
    );
  }

  Future<void> getPolygon() async {
    if (districtCubit.state.selectedItems == null) return;

    final selectedDistrictId = districtCubit.state.selectedItems!.key;
    final polygonRes = await _repo.getPolygonPath(
      districtId: selectedDistrictId,
    );

    polygonRes.fold((f) => polygonArray = [], (data) {
      if (data != null) {
        final result = data
            .replaceAll('[ ', '')
            .replaceAll(' , ', '|')
            .replaceAll(']', '');
        polygonArray = result.split('|').toList();
      } else {
        polygonArray = [];
      }
    });
  }

  Future<void> nextScreen() async {
    final bool validateResult = validateCubits();
    final DynamicStepCubit dynamicStepCubit = BlocProvider.of<DynamicStepCubit>(
      Get.context!,
      listen: false,
    );
    final bool isLoggedIn = LocalStorage.isTokenValid();

    if (formKey.currentState!.validate() && validateResult) {
      if (isLoggedIn) {
        groupValue = 2;
      } else {
        groupValue = 1;
      }
    } else {
      return;
    }

    loading.show;
    await getPolygon();
    loading.hide;

    if (isLoggedIn) {
      saveAddressPost.contactId = LocalStorage.getCrmUserId();
    }

    saveAddressPost.districtId = districtCubit.state.selectedItems?.key;
    saveAddressPost.cityId = cityCubit.state.selectedItems?.key;
    saveAddressPost.type = groupValue;
    saveAddressPost.addressNotes = houseNotes.text;
    saveAddressPost.houseType = houseTypeCubit.state.selectedItems?.key;
    saveAddressPost.houseNo = houseNumber.text;

    if (!isVilaSelected.value) {
      saveAddressPost.apartmentNo = apartmentNumber.text;
      saveAddressPost.floorNo = floorNumberCubit.state.selectedItems?.key;
    } else {
      saveAddressPost.floorNo = "0";
      saveAddressPost.apartmentNo = "0";
    }

    saveAddressPost.polygonData = polygonArray.isNotEmpty
        ? MapHelper.polygon(polygonArray)
        : <Polygon>{};

    dynamicStepCubit.getStepDetailsByActionName(
      args: saveAddressPost,
      actionName: dynamicStepCubit.actionStep.stepDetailsVm!.nextStepAction,
      serviceType: dynamicStepCubit.serviceType,
    );
  }

  bool validateCubits() {
    final list = [cityCubit, districtCubit, houseTypeCubit];
    if (!isVilaSelected.value) {
      list.add(floorNumberCubit);
    }
    return SelectItemValidator.validationfunction(
      selectitemsCubitList: list,
      // updateitemCubitList: [],
    );
  }
}
