import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:exp_intern_app/features/resource_group/domain/repo/resource_group_repo.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/base/request_status_enum.dart';
import 'resource_group_state.dart';

@injectable
class ResourceGroupCubit extends Cubit<ResourceGroupState> {
  final ResourceGroupRepo _repo;

  ResourceGroupCubit(this._repo) : super(const ResourceGroupState());

  Future<void> getResourceGroupsByService({required String serviceId}) async {
    emit(state.copyWith(resourceGroupsByServiceStatus: RequestStatus.loading));

    final result = await _repo.getResourceGroupsByService(serviceId: serviceId);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            resourceGroupsByServiceStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (resourceGroups) {
        emit(
          state.copyWith(
            resourceGroupsByServiceStatus: RequestStatus.success,
            resourceGroupsByService: resourceGroups,
          ),
        );
      },
    );
  }
}
