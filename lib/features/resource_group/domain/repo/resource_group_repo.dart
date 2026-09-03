import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';

abstract class ResourceGroupRepo {
  Future<List<Item>?> getResourceGroupsByService({
    required String serviceId,
  });
}