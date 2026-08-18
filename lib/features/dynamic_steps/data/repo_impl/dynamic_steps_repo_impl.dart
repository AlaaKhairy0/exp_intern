import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/features/dynamic_steps/data/models/dynamic_step_model.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/network/error/repo_error_handler.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../domain/repo/dynamic_steps_repo.dart';
import '../data_source/dynamic_steps_data_source.dart';

@LazySingleton(as: DynamicStepsRepository)
class DynamicStepsRepositoryImpl implements DynamicStepsRepository {
  final DynamicStepsDataSource _remoteDataSource;

  DynamicStepsRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, DynamicStepModel>> getFirstStep({
    required int serviceType,
    required String serviceId,
  }) async {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.getFirstStep(
        serviceType: serviceType,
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
  Future<Either<Failure, DynamicStepModel>> executeStepAction({
    required String controller,
    required String action,
    required String httpMethod,
    Map<String, dynamic>? queryParameters,
    dynamic body,
  }) async {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.executeStepAction(
        controller: controller,
        action: action,
        httpMethod: httpMethod,
        queryParameters: queryParameters,
        body: body,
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
  Future<Either<Failure, DynamicStepModel>> getStepDetailsByActionName({
    required int serviceType,
    required String stepId,
    required String actionName,
  }) {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.getStepDetailsByActionName(
        serviceType: serviceType,
        actionName: actionName,
        stepId: stepId,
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
