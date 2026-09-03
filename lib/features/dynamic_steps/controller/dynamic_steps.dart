import 'dart:convert';

import 'package:exp_intern_app/features/dynamic_steps/model/steps.dart';

import '../../../core/services/app_services.dart';
import '../../../core/utility/api_endpoints.dart';

/// SWAGGER DYNAMIC STEPS CONTROLLER
class DynamicStepsController {
  static Future<StepDetailsVm?> firstStepAction({
    String? serviceType,
    String? object,
  }) async {
    var url = object == null
        ? '${ApiEndpoints.firstStep}?serviceType=$serviceType'
        : 'api/Steps/FirstStep?serviceType=$serviceType&Object=$object';
    var result = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return result != null ? StepDetailsVm.fromJson(jsonDecode(result)) : null;
  }

  static Future<StepDetailsVm?> stepDetailsByActionName({
    String? actionName,
    String? serviceType,
    String? stepId,
  }) async {
    var result = await AppService.callService(
      actionType: ActionType.get,
      apiName:
          '${ApiEndpoints.stepDetailsByActionName}?serviceType=$serviceType&actionName=$actionName&stepId=$stepId',
      body: null,
    );

    return result != null ? StepDetailsVm.fromJson(jsonDecode(result)) : null;
  }

  static Future<StepDetailsVm?> alternativeStep({
    String? actionName,
    String? serviceType,
    String? stepId,
  }) async {
    var result = await AppService.callService(
      actionType: ActionType.get,
      apiName:
          'Steps/Alternative?serviceType=$serviceType&actionName=$actionName&stepId=$stepId',
      body: null,
    );

    return result != null ? StepDetailsVm.fromJson(jsonDecode(result)) : null;
  }
}
