import '../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../core/utility/request_status_enum.dart';

class ResourceGroupState {
  final RequestStatus resourceGroupsByServiceStatus;
  final List<Item> resourceGroupsByService;
  final String? errorMessage;

  const ResourceGroupState({
    this.resourceGroupsByServiceStatus = RequestStatus.initial,
    this.resourceGroupsByService = const [],
    this.errorMessage,
  });

  ResourceGroupState copyWith({
    RequestStatus? resourceGroupsByServiceStatus,
    List<Item>? resourceGroupsByService,
    String? errorMessage,
  }) {
    return ResourceGroupState(
      resourceGroupsByServiceStatus:
          resourceGroupsByServiceStatus ?? this.resourceGroupsByServiceStatus,
      resourceGroupsByService:
          resourceGroupsByService ?? this.resourceGroupsByService,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
