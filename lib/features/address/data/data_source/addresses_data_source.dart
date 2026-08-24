import 'package:exp_intern_app/core/base/base_response_model.dart';
import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';
import 'package:exp_intern_app/core/local_storage/local_storage.dart';
import 'package:exp_intern_app/core/network/api_endpoints.dart';
import 'package:exp_intern_app/core/network/dio_client.dart';
import 'package:exp_intern_app/core/network/error/data_source_error_handler.dart';
import 'package:exp_intern_app/features/address/data/models/saved_address_post.dart';
import 'package:exp_intern_app/features/address/data/models/saved_addresses_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart';

import '../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../dynamic_steps/model/steps.dart';

abstract class AddressesDataSource {
  Future<BaseResponseModel<SavedAddressesResponseModel>> getSavedAddresses({
    String? serviceId,
  });

  Future<BaseResponseModel<List<Item>>> getCities({String? serviceId});

  Future<BaseResponseModel<List<Item>>> getDistricts({
    String? serviceId,
    String? cityId,
  });

  Future<BaseResponseModel<List<Item>>> getHouseTypes();

  Future<BaseResponseModel<List<Item>>> getHousingFloors();

  Future<BaseResponseModel<bool>> checkCityAvailability({
    String? cityId,
    String? serviceType,
    String? hourlyServiceId,
  });

  Future<BaseResponseModel<bool>> checkDistrictAvailability({
    String? districtId,
    String? serviceId,
  });

  Future<BaseResponseModel<String>> getPolygonPath({String? districtId});
  Future<BaseResponseModel<ActionStep>> addNewAddress({required SaveAddressPost newAddress});
}

@LazySingleton(as: AddressesDataSource)
class AddressesDataSourceImpl implements AddressesDataSource {
  final DioClient _dioClient;

  AddressesDataSourceImpl(this._dioClient);

  @override
  Future<BaseResponseModel<SavedAddressesResponseModel>> getSavedAddresses({
    String? serviceId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.savedAddresses,
        queryParameters: {
          'contactId': LocalStorage.getCrmUserId(),
          'serviceId': serviceId,
        },
      );
      return BaseResponseModel<SavedAddressesResponseModel>.fromJson(
        response.data,
        (json) => SavedAddressesResponseModel.fromJson(json),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<Item>>> getCities({String? serviceId}) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.activeCities,
        queryParameters: {'serviceId': serviceId},
      );
      return BaseResponseModel<List<Item>>.fromJson(
        response.data,
        (json) => (json as List)
            .map((item) => Item.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<Item>>> getDistricts({
    String? serviceId,
    String? cityId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.cityDistricts,
        queryParameters: {'cityId': cityId, 'serviceId': serviceId},
      );
      return BaseResponseModel<List<Item>>.fromJson(
        response.data,
        (json) => (json as List)
            .map((item) => Item.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<Item>>> getHouseTypes() {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(ApiEndpoints.housingTypes);
      return BaseResponseModel<List<Item>>.fromJson(
        response.data,
        (json) => (json as List)
            .map((item) => Item.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<bool>> checkCityAvailability({
    String? cityId,
    String? serviceType,
    String? hourlyServiceId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.checkCityAvailability,
        queryParameters: {
          'cityId': cityId,
          'serviceType': serviceType,
          if (hourlyServiceId != null) 'hourlyServiceId': hourlyServiceId,
        },
      );

      final rawData = response.data['data'];
      final bool isAvailable = rawData == null;

      return BaseResponseModel<bool>(
        status: response.data['status'],
        message: response.data['message'],
        code: response.data['code'],
        location: response.data['location'],
        data: isAvailable,
      );
    });
  }

  @override
  Future<BaseResponseModel<bool>> checkDistrictAvailability({
    String? districtId,
    String? serviceId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.checkCityAvailability,
        queryParameters: {
          'districtId': districtId,
          if (serviceId != null) 'serviceId': serviceId,
        },
      );

      final rawData = response.data['data'];
      final bool isAvailable = rawData == null;

      return BaseResponseModel<bool>(
        status: response.data['status'],
        message: response.data['message'],
        code: response.data['code'],
        location: response.data['location'],
        data: isAvailable,
      );
    });
  }

  @override
  Future<BaseResponseModel<List<Item>>> getHousingFloors() {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(ApiEndpoints.housingFloors);
      return BaseResponseModel<List<Item>>.fromJson(
        response.data,
        (json) => (json as List)
            .map((item) => Item.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<String>> getPolygonPath({String? districtId}) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.getPolygonPath,
        queryParameters: {'districtId': districtId},
      );
      return BaseResponseModel<String>.fromJson(
        response.data,
        (json) => json as String,
      );
    });
  }

  @override
  Future<BaseResponseModel<ActionStep>> addNewAddress({required SaveAddressPost newAddress}) {
    return remoteDataSourceHandler(() async {
      final stepDetails = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).actionStep.stepDetailsVm;
      final endpoint = '${stepDetails?.controller}/${stepDetails?.action}';
      final isPost = stepDetails?.httpMethod?.toLowerCase() == 'post';
      final stepId = BlocProvider.of<DynamicStepCubit>(
        Get.context!,
        listen: false,
      ).firstStep.stepId;

      final queryParams = {'stepId': stepId};

      final response = isPost
          ? await _dioClient.post(
        endpoint,
        queryParameters: queryParams,
        data: newAddress.toJson(),
      )
          : await _dioClient.get(endpoint, queryParameters: queryParams);

      return BaseResponseModel<ActionStep>.fromJson(
        response.data,
            (json) => ActionStep.fromJson(json as Map<String, dynamic>),
      );
    });
  }
}
