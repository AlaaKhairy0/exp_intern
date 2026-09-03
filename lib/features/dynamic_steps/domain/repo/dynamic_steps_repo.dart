import '../../model/steps.dart';

abstract class DynamicStepsRepository {
  Future<StepDetailsVm?> getFirstStep({
    required String serviceType,
    required String serviceId,
  });

  Future<ActionStep?> executeStepAction({
    required String controller,
    required String action,
    required String httpMethod,
    Map<String, dynamic>? queryParameters,
    dynamic body,
  });

  Future<StepDetailsVm?> getStepDetailsByActionName({
    required int serviceType,
    required String stepId,
    required String actionName,
  });
}