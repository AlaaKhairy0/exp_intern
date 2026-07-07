import '../../../../core/base/request_status_enum.dart';
import '../../data/models/nationalities_model.dart';

class ResourceGroupState {
  final RequestStatus resourceGroupsByServiceStatus;
  final List<NationalitiesModel> resourceGroupsByService;
  final String? errorMessage;

  const ResourceGroupState({
    this.resourceGroupsByServiceStatus = RequestStatus.initial,
    this.resourceGroupsByService = const [],
    this.errorMessage,
  });

  ResourceGroupState copyWith({
    RequestStatus? resourceGroupsByServiceStatus,
    List<NationalitiesModel>? resourceGroupsByService,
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
