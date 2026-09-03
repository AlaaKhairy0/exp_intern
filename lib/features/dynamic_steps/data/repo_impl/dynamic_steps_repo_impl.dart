import 'package:injectable/injectable.dart';

import '../../domain/repo/dynamic_steps_repo.dart';
import '../../model/steps.dart';
import '../data_source/dynamic_steps_data_source.dart';

@LazySingleton(as: DynamicStepsRepository)
class DynamicStepsRepositoryImpl implements DynamicStepsRepository {
  final DynamicStepsDataSource _remoteDataSource;

  DynamicStepsRepositoryImpl(this._remoteDataSource);

  @override
  Future<StepDetailsVm?> getFirstStep({
    required String serviceType,
    required String serviceId,
  }) async {
    return await _remoteDataSource.getFirstStep(
      serviceType: serviceType,
      serviceId: serviceId,
    );
  }

  @override
  Future<ActionStep?> executeStepAction({
    required String controller,
    required String action,
    required String httpMethod,
    Map<String, dynamic>? queryParameters,
    dynamic body,
  }) async {
    return await _remoteDataSource.executeStepAction(
      controller: controller,
      action: action,
      httpMethod: httpMethod,
      queryParameters: queryParameters,
      body: body,
    );
  }

  @override
  Future<StepDetailsVm?> getStepDetailsByActionName({
    required int serviceType,
    required String stepId,
    required String actionName,
  }) async {
    return await _remoteDataSource.getStepDetailsByActionName(
      serviceType: serviceType,
      actionName: actionName,
      stepId: stepId,
    );
  }
}