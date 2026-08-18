import '../../../../core/base/request_status_enum.dart';
import '../../data/models/dynamic_step_model.dart';

class DynamicStepsState {
  final RequestStatus getStepStatus;

  final DynamicStepModel? currentStepData;
  final String? errorMessage;

  const DynamicStepsState({
    this.getStepStatus = RequestStatus.initial,
    this.currentStepData,
    this.errorMessage,
  });

  DynamicStepsState copyWith({
    RequestStatus? getStepStatus,
    DynamicStepModel? currentStepData,
    String? errorMessage,
  }) {
    return DynamicStepsState(
      getStepStatus: getStepStatus ?? this.getStepStatus,
      currentStepData: currentStepData ?? this.currentStepData,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}