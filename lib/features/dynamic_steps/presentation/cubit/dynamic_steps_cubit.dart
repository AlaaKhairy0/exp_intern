import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/base/request_status_enum.dart';
import '../../domain/repo/dynamic_steps_repo.dart';
import 'dynamic_steps_state.dart';

@injectable
class DynamicStepsCubit extends Cubit<DynamicStepsState> {
  final DynamicStepsRepository _dynamicStepsRepository;

  DynamicStepsCubit(this._dynamicStepsRepository)
    : super(const DynamicStepsState());

  Future<void> getFirstStep({
    required int serviceType,
    required String serviceId,
  }) async {
    emit(state.copyWith(getStepStatus: RequestStatus.loading));

    final result = await _dynamicStepsRepository.getFirstStep(
      serviceType: serviceType,
      serviceId: serviceId,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            getStepStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (firstStepData) {
        emit(
          state.copyWith(
            getStepStatus: RequestStatus.success,
            currentStepData: firstStepData,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> executeStepAction({
    required String controller,
    required String action,
    required String httpMethod,
    Map<String, dynamic>? queryParameters,
    dynamic body,
  }) async {
    emit(state.copyWith(getStepStatus: RequestStatus.loading));

    final result = await _dynamicStepsRepository.executeStepAction(
      controller: controller,
      action: action,
      httpMethod: httpMethod,
      queryParameters: queryParameters,
      body: body,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            getStepStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (nextStepData) {
        emit(
          state.copyWith(
            getStepStatus: RequestStatus.success,
            currentStepData: nextStepData,
            errorMessage: null,
          ),
        );
      },
    );
  }

  Future<void> getStepDetailsByActionName({
    required int serviceType,
    required String stepId,
    required String actionName,
  }) async {
    emit(state.copyWith(getStepStatus: RequestStatus.loading));

    final result = await _dynamicStepsRepository.getStepDetailsByActionName(
      serviceType: serviceType,
      actionName: actionName,
      stepId: stepId,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            getStepStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (stepByActionName) {
        emit(
          state.copyWith(
            getStepStatus: RequestStatus.success,
            currentStepData: stepByActionName,
            errorMessage: null,
          ),
        );
      },
    );
  }

  void resetStatus() {
    emit(
      state.copyWith(getStepStatus: RequestStatus.initial, errorMessage: null),
    );
  }
}
