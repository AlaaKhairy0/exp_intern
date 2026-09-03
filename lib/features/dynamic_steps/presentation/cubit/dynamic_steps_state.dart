import '../../../../core/utility/request_status_enum.dart';

class DynamicStepsState {
  final RequestStatus getStepStatus;
  final dynamic currentStepData;
  final String? errorMessage;

  const DynamicStepsState({
    this.getStepStatus = RequestStatus.initial,
    this.currentStepData,
    this.errorMessage,
  });

  DynamicStepsState copyWith({
    RequestStatus? getStepStatus,
    dynamic currentStepData,
    String? errorMessage,
  }) {
    return DynamicStepsState(
      getStepStatus: getStepStatus ?? this.getStepStatus,
      currentStepData: currentStepData ?? this.currentStepData,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}