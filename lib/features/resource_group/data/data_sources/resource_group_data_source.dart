import 'package:exp_intern_app/core/base/base_response_model.dart';
import 'package:exp_intern_app/features/resource_group/data/models/nationalities_model.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/error/data_source_error_handler.dart';

abstract class ResourceGroupDataSource {
  Future<BaseResponseModel<List<NationalitiesModel>>>
  getResourceGroupsByService({required String serviceId});
}

@LazySingleton(as: ResourceGroupDataSource)
class ResourceGroupDataSourceImpl implements ResourceGroupDataSource {
  final DioClient _dioClient;

  ResourceGroupDataSourceImpl(this._dioClient);

  @override
  Future<BaseResponseModel<List<NationalitiesModel>>>
  getResourceGroupsByService({required String serviceId}) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.resourceGroupsByService,
        queryParameters: {'serviceId': serviceId},
      );
      return BaseResponseModel<List<NationalitiesModel>>.fromJson(
        response.data,
        (json) => (json as List)
            .map(
              (item) =>
                  NationalitiesModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    });
  }
}
