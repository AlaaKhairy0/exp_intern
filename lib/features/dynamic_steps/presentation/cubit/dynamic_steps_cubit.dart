import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/utility/request_status_enum.dart';
import '../../domain/repo/dynamic_steps_repo.dart';
import 'dynamic_steps_state.dart';

@injectable
class DynamicStepsCubit extends Cubit<DynamicStepsState> {
  final DynamicStepsRepository _dynamicStepsRepository;

  DynamicStepsCubit(this._dynamicStepsRepository)
      : super(const DynamicStepsState());

  Future<void> getFirstStep({
    required String serviceType,
    required String serviceId,
  }) async {
    emit(state.copyWith(getStepStatus: RequestStatus.loading));

    final result = await _dynamicStepsRepository.getFirstStep(
      serviceType: serviceType,
      serviceId: serviceId,
    );

    if (result != null) {
      emit(
        state.copyWith(
          getStepStatus: RequestStatus.success,
          currentStepData: result,
          errorMessage: null,
        ),
      );
    } else {
      emit(
        state.copyWith(
          getStepStatus: RequestStatus.error,
          errorMessage: 'فشل في جلب البيانات',
        ),
      );
    }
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

    if (result != null) {
      emit(
        state.copyWith(
          getStepStatus: RequestStatus.success,
          currentStepData: result,
          errorMessage: null,
        ),
      );
    } else {
      emit(
        state.copyWith(
          getStepStatus: RequestStatus.error,
          errorMessage: 'فشل في تنفيذ الخطوة',
        ),
      );
    }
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

    if (result != null) {
      emit(
        state.copyWith(
          getStepStatus: RequestStatus.success,
          currentStepData: result,
          errorMessage: null,
        ),
      );
    } else {
      emit(
        state.copyWith(
          getStepStatus: RequestStatus.error,
          errorMessage: 'فشل في جلب تفاصيل الخطوة',
        ),
      );
    }
  }

  void resetStatus() {
    emit(
      state.copyWith(getStepStatus: RequestStatus.initial, errorMessage: null),
    );
  }
}