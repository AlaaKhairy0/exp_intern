import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';
import 'package:exp_intern_app/features/resource_group/data/data_sources/resource_group_data_source.dart';
import 'package:exp_intern_app/features/resource_group/data/models/nationalities_model.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/error/repo_error_handler.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../domain/repo/resource_group_repo.dart';

@LazySingleton(as: ResourceGroupRepo)
class ResourceGroupRepoImpl implements ResourceGroupRepo {
  final ResourceGroupDataSource _dataSource;

  ResourceGroupRepoImpl(this._dataSource);

  @override
  Future<Either<Failure, List<NationalitiesModel>>> getResourceGroupsByService({
    required String serviceId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getResourceGroupsByService(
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
