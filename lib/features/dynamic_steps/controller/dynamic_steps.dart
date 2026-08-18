import 'package:exp_intern_app/features/dynamic_steps/model/steps.dart';

import '../../../core/di/injection.dart';
import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';

/// SWAGGER DYNAMIC STEPS CONTROLLER
class DynamicStepsController {
  static final DioClient _dioClient = instance<DioClient>();

  static Future<StepDetailsVm?> firstStepAction({
    String? serviceType,
    String? object,
  }) async {
    try {
      final response = await _dioClient.get(
        ApiEndpoints.firstStep,
        queryParameters: {
          if (serviceType != null) 'serviceType': serviceType,
          if (object != null) 'Object': object,
        },
      );

      return _parseResponse(response.data);
    } catch (e) {
      return null;
    }
  }

  static Future<StepDetailsVm?> stepDetailsByActionName({
    String? actionName,
    String? serviceType,
    String? stepId,
  }) async {
    try {
      final response = await _dioClient.get(
        ApiEndpoints.stepDetailsByActionName,
        queryParameters: {
          if (serviceType != null) 'serviceType': serviceType,
          if (actionName != null) 'actionName': actionName,
          if (stepId != null) 'stepId': stepId,
        },
      );

      return _parseResponse(response.data);
    } catch (e) {
      return null;
    }
  }

  static Future<StepDetailsVm?> alternativeStep({
    String? actionName,
    String? serviceType,
    String? stepId,
  }) async {
    try {
      final response = await _dioClient.get(
        'Steps/Alternative',
        queryParameters: {
          if (serviceType != null) 'serviceType': serviceType,
          if (actionName != null) 'actionName': actionName,
          if (stepId != null) 'stepId': stepId,
        },
      );

      return _parseResponse(response.data);
    } catch (e) {
      return null;
    }
  }

  static StepDetailsVm? _parseResponse(dynamic data) {
    if (data == null) return null;

    dynamic jsonMap = data;

    if (jsonMap is Map<String, dynamic>) {
      if (jsonMap.containsKey('data') && jsonMap['data'] != null) {
        return StepDetailsVm.fromJson(jsonMap['data'] as Map<String, dynamic>);
      }
      return StepDetailsVm.fromJson(jsonMap);
    }

    return null;
  }
}