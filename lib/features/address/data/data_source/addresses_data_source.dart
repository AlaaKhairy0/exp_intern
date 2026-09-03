import 'dart:convert';
import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';
import 'package:exp_intern_app/core/helper/local_storage_helper.dart';
import 'package:exp_intern_app/features/address/data/models/saved_address_post.dart';
import 'package:exp_intern_app/features/address/data/models/saved_addresses_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/helper/local_store.dart';
import '../../../../core/services/app_services.dart';
import '../../../../core/utility/api_endpoints.dart';
import '../../../../core/utility/local_storge_key.dart';
import '../../../authentication/data/models/login_response_model.dart';
import '../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../dynamic_steps/model/steps.dart';

abstract class AddressesDataSource {
  Future<SavedAddressesResponseModel?> getSavedAddresses({String? serviceId});

  Future<List<Item>?> getCities({String? serviceId});

  Future<List<Item>?> getDistricts({String? serviceId, String? cityId});

  Future<List<Item>?> getHouseTypes();

  Future<List<Item>?> getHousingFloors();

  Future<bool?> checkCityAvailability({
    String? cityId,
    String? serviceType,
    String? hourlyServiceId,
  });

  Future<bool?> checkDistrictAvailability({
    String? districtId,
    String? serviceId,
  });

  Future<String?> getPolygonPath({String? districtId});

  Future<ActionStep?> addNewAddress({required SaveAddressPost newAddress});
}

@LazySingleton(as: AddressesDataSource)
class AddressesDataSourceImpl implements AddressesDataSource {
  @override
  Future<SavedAddressesResponseModel?> getSavedAddresses({
    String? serviceId,
  }) async {
    String? contactId = await LocalStorage.getCrmUserId();
    var url = '${ApiEndpoints.savedAddresses}?contactId=$contactId';
    if (serviceId != null) url = '$url&serviceId=$serviceId';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? SavedAddressesResponseModel.fromJson(json.decode(responseData))
        : null;
  }

  @override
  Future<List<Item>?> getCities({String? serviceId}) async {
    var url = ApiEndpoints.activeCities;
    if (serviceId != null) url = '$url?serviceId=$serviceId';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
              .map((e) => Item.fromJson(e))
              .toList()
        : null;
  }

  @override
  Future<List<Item>?> getDistricts({String? serviceId, String? cityId}) async {
    var url = '${ApiEndpoints.cityDistricts}?cityId=$cityId';
    if (serviceId != null) url = '$url&serviceId=$serviceId';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
              .map((e) => Item.fromJson(e))
              .toList()
        : null;
  }

  @override
  Future<List<Item>?> getHouseTypes() async {
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: ApiEndpoints.housingTypes,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
              .map((e) => Item.fromJson(e))
              .toList()
        : null;
  }

  @override
  Future<List<Item>?> getHousingFloors() async {
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: ApiEndpoints.housingFloors,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
              .map((e) => Item.fromJson(e))
              .toList()
        : null;
  }

  @override
  Future<bool?> checkCityAvailability({
    String? cityId,
    String? serviceType,
    String? hourlyServiceId,
  }) async {
    var url =
        '${ApiEndpoints.checkCityAvailability}?cityId=$cityId&serviceType=$serviceType';
    if (hourlyServiceId != null) url = '$url&hourlyServiceId=$hourlyServiceId';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData == null;
  }

  @override
  Future<bool?> checkDistrictAvailability({
    String? districtId,
    String? serviceId,
  }) async {
    var url = '${ApiEndpoints.checkCityAvailability}?districtId=$districtId';
    if (serviceId != null) url = '$url&serviceId=$serviceId';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData == null;
  }

  @override
  Future<String?> getPolygonPath({String? districtId}) async {
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: '${ApiEndpoints.getPolygonPath}?districtId=$districtId',
      body: null,
    );

    return responseData?.replaceAll('"', '');
  }

  @override
  Future<ActionStep?> addNewAddress({
    required SaveAddressPost newAddress,
  }) async {
    final dynamicStepCubit = BlocProvider.of<DynamicStepCubit>(
      Get.context!,
      listen: false,
    );
    final stepDetails = dynamicStepCubit.actionStep.stepDetailsVm;
    final stepId = dynamicStepCubit.firstStep.stepId;

    final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';
    final endpoint =
        '${stepDetails?.controller}/${stepDetails?.action}?stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: endpoint,
      body: isPost ? newAddress.toJson() : null,
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData))
        : null;
  }
}
