import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:exp_intern_app/core/network/error/failure.dart';
import 'package:exp_intern_app/core/network/error/repo_error_handler.dart';
import 'package:exp_intern_app/features/services/data/data_source/services_data_source.dart';

import 'package:exp_intern_app/features/services/data/models/service_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/error/exception.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../domain/repo/services_repo.dart';

@LazySingleton(as: ServicesRepo)
class ServicesRepoImpl implements ServicesRepo {
  final ServicesDataSource _remoteDataSource;

  ServicesRepoImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<ServiceModel>>> getServicesForService({
    required int serviceType,
  }) {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.getServicesForService(
        serviceType: serviceType,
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
