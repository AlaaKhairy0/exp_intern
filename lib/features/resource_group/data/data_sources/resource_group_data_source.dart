import 'dart:convert';
import 'package:exp_intern_app/features/resource_group/data/models/nationalities_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../core/services/app_services.dart';
import '../../../../core/utility/api_endpoints.dart';

abstract class ResourceGroupDataSource {
  Future<List<Item>?> getResourceGroupsByService({
    required String serviceId,
  });
}

@LazySingleton(as: ResourceGroupDataSource)
class ResourceGroupDataSourceImpl implements ResourceGroupDataSource {
  @override
  Future<List<Item>?> getResourceGroupsByService({
    required String serviceId,
  }) async {
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: '${ApiEndpoints.resourceGroupsByService}?serviceId=$serviceId',
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
        .map((e) => Item.fromJson(e))
        .toList()
        : null;
  }
}