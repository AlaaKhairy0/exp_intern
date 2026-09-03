import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/services/app_services.dart';
import '../../../../core/utility/api_endpoints.dart';
import '../models/service_model.dart';

abstract class ServicesDataSource {
  Future<List<ServiceModel>?> getServicesForService({
    required String serviceType,
  });
}

@LazySingleton(as: ServicesDataSource)
class ServicesDataSourceImpl implements ServicesDataSource {
  @override
  Future<List<ServiceModel>?> getServicesForService({
    required String serviceType,
  }) async {
    final url = '${ApiEndpoints.servicesForService}?serviceType=$serviceType';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
        .map((e) => ServiceModel.fromJson(e as Map<String, dynamic>))
        .toList()
        : null;
  }
}