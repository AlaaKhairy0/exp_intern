import 'package:injectable/injectable.dart';

import '../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../domain/repo/resource_group_repo.dart';
import '../data_sources/resource_group_data_source.dart';

@LazySingleton(as: ResourceGroupRepo)
class ResourceGroupRepoImpl implements ResourceGroupRepo {
  final ResourceGroupDataSource _resourceGroupDataSource;

  ResourceGroupRepoImpl(this._resourceGroupDataSource);

  @override
  Future<List<Item>?> getResourceGroupsByService({
    required String serviceId,
  }) async {
    return await _resourceGroupDataSource.getResourceGroupsByService(
      serviceId: serviceId,
    );
  }
}