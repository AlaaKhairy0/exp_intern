import 'package:dio/dio.dart';
import 'package:exp_intern_app/core/base/base_response_model.dart';
import 'package:exp_intern_app/core/network/api_endpoints.dart';
import 'package:exp_intern_app/core/network/dio_client.dart';
import 'package:exp_intern_app/core/network/error/data_source_error_handler.dart';
import 'package:exp_intern_app/features/services/data/models/service_model.dart';
import 'package:injectable/injectable.dart';

abstract class ServicesDataSource {
  Future<BaseResponseModel<List<ServiceModel>>> getServicesForService({
    required int serviceType,
  });
}

@LazySingleton(as: ServicesDataSource)
class ServicesDataSourceImpl implements ServicesDataSource {
  final DioClient _dioClient;

  ServicesDataSourceImpl(this._dioClient);

  @override
  Future<BaseResponseModel<List<ServiceModel>>> getServicesForService({
    required int serviceType,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.servicesForService,
        queryParameters: {'serviceType': serviceType},
        options: Options(extra: {'requiresAuth': false}),
      );
      return BaseResponseModel.fromJson(
        response.data,
            (data) {
          return (data as List)
              .map((e) => ServiceModel.fromJson(e as Map<String, dynamic>))
              .toList();
        },
      );
    });
  }
}
