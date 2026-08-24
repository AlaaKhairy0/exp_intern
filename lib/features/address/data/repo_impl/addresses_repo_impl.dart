import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';
import 'package:exp_intern_app/core/network/error/repo_error_handler.dart';
import 'package:exp_intern_app/features/address/data/data_source/addresses_data_source.dart';
import 'package:exp_intern_app/features/address/data/models/saved_address_post.dart';
import 'package:exp_intern_app/features/address/data/models/saved_addresses_response_model.dart';
import 'package:exp_intern_app/features/address/domain/repo/addresses_repo.dart';
import 'package:exp_intern_app/features/dynamic_steps/model/steps.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/error/exception.dart';
import '../../../../generated/locale_keys.g.dart';

@LazySingleton(as: AddressesRepo)
class AddressesRepoImpl implements AddressesRepo {
  final AddressesDataSource _remoteDataSource;

  AddressesRepoImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, SavedAddressesResponseModel>> getSavedAddresses({
    String? serviceId,
  }) {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.getSavedAddresses(
        serviceId: serviceId,
      );
      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<Item>>> getCities({String? serviceId}) {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.getCities(serviceId: serviceId);
      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<Item>>> getDistricts({
    String? cityId,
    String? serviceId,
  }) {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.getDistricts(
        cityId: cityId,
        serviceId: serviceId,
      );
      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<Item>>> getHouseTypes() {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.getHouseTypes();
      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, bool>> checkCityAvailability({
    String? cityId,
    String? serviceType,
    String? hourlyServiceId,
  }) {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.checkCityAvailability(
        cityId: cityId,
        serviceType: serviceType,
        hourlyServiceId: hourlyServiceId,
      );
      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, bool>> checkDistrictAvailability({
    String? districtId,
    String? serviceId,
  }) {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.checkDistrictAvailability(
        districtId: districtId,
        serviceId: serviceId,
      );
      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<Item>>> getHousingFloors() {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.getHousingFloors();
      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, String>> getPolygonPath({String? districtId}) {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.getPolygonPath(
        districtId: districtId,
      );
      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, ActionStep>> addNewAddress({
    required SaveAddressPost newAddress,
  }) {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.addNewAddress(
        newAddress: newAddress,
      );
      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }
}
