import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/services/app_services.dart';
import '../../../../core/utility/api_endpoints.dart';
import '../../../dynamic_steps/model/steps.dart';

abstract class DynamicStepsDataSource {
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

@LazySingleton(as: DynamicStepsDataSource)
class DynamicStepsDataSourceImpl implements DynamicStepsDataSource {
  @override
  Future<StepDetailsVm?> getFirstStep({
    required String serviceType,
    required String serviceId,
  }) async {
    final objectJson = jsonEncode({'ServiceId': serviceId, 'FromOffer': false});
    final url =
        '${ApiEndpoints.firstStep}?serviceType=$serviceType&Object=${Uri.encodeComponent(objectJson)}';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? StepDetailsVm.fromJson(json.decode(responseData))
        : null;
  }

  @override
  Future<ActionStep?> executeStepAction({
    required String controller,
    required String action,
    required String httpMethod,
    Map<String, dynamic>? queryParameters,
    dynamic body,
  }) async {
    var path = '$controller/$action';

    if (queryParameters != null && queryParameters.isNotEmpty) {
      final queryString = Uri(queryParameters: queryParameters).query;
      path = '$path?$queryString';
    }

    final isPost = httpMethod.toLowerCase() == 'post';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: path,
      body: isPost ? body : null,
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData))
        : null;
  }

  @override
  Future<StepDetailsVm?> getStepDetailsByActionName({
    required int serviceType,
    required String stepId,
    required String actionName,
  }) async {
    final url =
        '${ApiEndpoints.stepDetailsByActionName}?serviceType=$serviceType&actionName=$actionName&stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? StepDetailsVm.fromJson(json.decode(responseData))
        : null;
  }
}