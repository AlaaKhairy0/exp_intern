import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:exp_intern_app/core/network/api_endpoints.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/base/base_response_model.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/error/data_source_error_handler.dart';
import '../models/dynamic_step_model.dart';

abstract class DynamicStepsDataSource {
  Future<BaseResponseModel<DynamicStepModel>> getFirstStep({
    required int serviceType,
    required String serviceId,
  });

  Future<BaseResponseModel<DynamicStepModel>> executeStepAction({
    required String controller,
    required String action,
    required String httpMethod,
    Map<String, dynamic>? queryParameters,
    dynamic body,
  });

  Future<BaseResponseModel<DynamicStepModel>> getStepDetailsByActionName({
    required int serviceType,
    required String stepId,
    required String actionName,
  });
}

@LazySingleton(as: DynamicStepsDataSource)
class DynamicStepsDataSourceImpl implements DynamicStepsDataSource {
  final DioClient _dioClient;

  DynamicStepsDataSourceImpl(this._dioClient);

  @override
  Future<BaseResponseModel<DynamicStepModel>> getFirstStep({
    required int serviceType,
    required String serviceId,
  }) async {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.firstStep,

        queryParameters: {
          'serviceType': serviceType,
          'Object': jsonEncode({'ServiceId': serviceId, 'FromOffer': false}),
        },
      );
      return BaseResponseModel<DynamicStepModel>.fromJson(
        response.data,
        (json) => DynamicStepModel.fromJson(json),
      );
    });
  }

  @override
  Future<BaseResponseModel<DynamicStepModel>> executeStepAction({
    required String controller,
    required String action,
    required String httpMethod,
    Map<String, dynamic>? queryParameters,
    dynamic body,
  }) async {
    return remoteDataSourceHandler(() async {
      final String path = '$controller/$action';
      final Response response;

      if (httpMethod.toLowerCase() == 'post') {
        response = await _dioClient.post(
          path,
          data: body,
          queryParameters: queryParameters,
        );
      } else {
        response = await _dioClient.get(path, queryParameters: queryParameters);
      }

      return BaseResponseModel<DynamicStepModel>.fromJson(
        response.data,
        (json) => DynamicStepModel.fromJson(json),
      );
    });
  }

  @override
  Future<BaseResponseModel<DynamicStepModel>> getStepDetailsByActionName({required int serviceType, required String stepId, required String actionName}) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.stepDetailsByActionName,

        queryParameters: {
          'serviceType': serviceType,
          'actionName': actionName,
          'stepId': stepId,
        },
      );
      return BaseResponseModel<DynamicStepModel>.fromJson(
        response.data,
            (json) => DynamicStepModel.fromJson(json),
      );
    });
  }
}
