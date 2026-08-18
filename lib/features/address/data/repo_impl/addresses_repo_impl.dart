import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';
import 'package:exp_intern_app/core/network/error/repo_error_handler.dart';
import 'package:exp_intern_app/features/address/data/data_source/addresses_data_source.dart';
import 'package:exp_intern_app/features/address/data/models/saved_addresses_response_model.dart';
import 'package:exp_intern_app/features/address/domain/repo/addresses_repo.dart';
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


}
