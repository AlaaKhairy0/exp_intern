import 'package:exp_intern_app/features/services/hours_service/domain/repo/hourly_contract_repo.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/cubit/hourly_contract_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/base/request_status_enum.dart';
import '../../data/models/dynamic_hourly_reservation_model.dart';

@injectable
class HourlyContractCubit extends Cubit<HourlyContractState> {
  final HourlyContractRepo _repo;

  HourlyContractCubit(this._repo) : super(const HourlyContractState());

  Future<void> getShifts({required String serviceId}) async {
    emit(state.copyWith(shiftsStatus: RequestStatus.loading));

    final result = await _repo.getShifts(serviceId: serviceId);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            shiftsStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (shiftsList) {
        emit(
          state.copyWith(
            shiftsStatus: RequestStatus.success,
            shiftsList: shiftsList,
          ),
        );
      },
    );
  }

  Future<void> getContractDuration({required String serviceId}) async {
    emit(state.copyWith(contractDurationStatus: RequestStatus.loading));

    final result = await _repo.getContractDuration(serviceId: serviceId);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            contractDurationStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (durationList) {
        emit(
          state.copyWith(
            contractDurationStatus: RequestStatus.success,
            contractDurationList: durationList,
          ),
        );
      },
    );
  }

  Future<void> getNumberOfVisits({required String serviceId}) async {
    emit(state.copyWith(numOfVisitsStatus: RequestStatus.loading));

    final result = await _repo.getNumberOfVisits(serviceId: serviceId);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            numOfVisitsStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (visitsList) {
        emit(
          state.copyWith(
            numOfVisitsStatus: RequestStatus.success,
            numOfVisitsList: visitsList,
          ),
        );
      },
    );
  }

  Future<void> getNumberOfWorkers({required String serviceId}) async {
    emit(state.copyWith(numOfWorkersStatus: RequestStatus.loading));

    final result = await _repo.getNumberOfWorkers(serviceId: serviceId);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            numOfWorkersStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (workersList) {
        emit(
          state.copyWith(
            numOfWorkersStatus: RequestStatus.success,
            numOfWorkersList: workersList,
          ),
        );
      },
    );
  }

  Future<void> getShiftHours({
    required String serviceId,
    required int shift,
  }) async {
    emit(state.copyWith(shiftHoursStatus: RequestStatus.loading));

    final result = await _repo.getShiftHours(
      serviceId: serviceId,
      shift: shift,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            shiftHoursStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (shiftHoursList) {
        emit(
          state.copyWith(
            shiftHoursStatus: RequestStatus.success,
            shiftHoursList: shiftHoursList,
          ),
        );
      },
    );
  }

  Future<void> getTimeSlots({
    required String serviceId,
    required String stepId,
    required int shift,
    required int hours,
  }) async {
    emit(state.copyWith(timeSlotsStatus: RequestStatus.loading));

    final result = await _repo.getTimeSlots(
      serviceId: serviceId,
      stepId: stepId,
      shift: shift,
      hours: hours,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            timeSlotsStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (timeSlotsList) {
        emit(
          state.copyWith(
            timeSlotsStatus: RequestStatus.success,
            timeSlotsList: timeSlotsList,
          ),
        );
      },
    );
  }

  Future<void> getArrivalTime({required String timeSlotId}) async {
    emit(state.copyWith(arrivalTimeStatus: RequestStatus.loading));

    final result = await _repo.getArrivalTime(timeSlotId: timeSlotId);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            arrivalTimeStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (arrivalTime) {
        emit(
          state.copyWith(
            arrivalTimeStatus: RequestStatus.success,
            arrivalTime: arrivalTime,
          ),
        );
      },
    );
  }

  Future<void> getAvailableDaysWithDate({
    required String stepId,
    required DynamicHourlyReservationModel requestModel,
  }) async {
    emit(state.copyWith(availableDaysWithDateStatus: RequestStatus.loading));

    final result = await _repo.getAvailableDaysWithDate(
      stepId: stepId,
      requestModel: requestModel,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            availableDaysWithDateStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (availableDaysWithDate) {
        emit(
          state.copyWith(
            availableDaysWithDateStatus: RequestStatus.success,
            availableDaysWithDateList: availableDaysWithDate,
          ),
        );
      },
    );
  }

  Future<void> getFixedPackages({
    required String stepId,
    required String nationalityId,
    required int shift,
  }) async {
    emit(state.copyWith(fixedPackagesStatus: RequestStatus.loading));

    final result = await _repo.getFixedPackages(
      stepId: stepId,
      nationalityId: nationalityId,
      shift: shift,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            fixedPackagesStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (fixedPackages) {
        emit(
          state.copyWith(
            fixedPackagesStatus: RequestStatus.success,
            fixedPackages: fixedPackages,
          ),
        );
      },
    );
  }

  void filterPackagesLocal({
    int? selectedShiftHour,
    int? selectedContractDuration,
    String? selectedTimeSlotId,
  }) {
    if (state.fixedPackages == null) return;

    final allPackages = state.fixedPackages!.selectedPackages;

    final filtered = allPackages.where((package) {
      final matchesHours = selectedShiftHour == null || package.hoursNumber == selectedShiftHour;
      final matchesDuration = selectedContractDuration == null || package.contractDuration == selectedContractDuration;
      final matchesTimeSlot = selectedTimeSlotId == null || package.timeSlotId == selectedTimeSlotId;

      return matchesHours && matchesDuration && matchesTimeSlot;
    }).toList();

    emit(state.copyWith(filteredPackages: filtered));
  }

  Future<void> getHourlyPricing({
    required String stepId,
    required DynamicHourlyReservationModel requestModel,
  }) async {
    emit(state.copyWith(hourlyPricingStatus: RequestStatus.loading));

    final result = await _repo.getHourlyPricing(
      stepId: stepId,
      requestModel: requestModel,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            hourlyPricingStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (hourlyPricing) {
        emit(
          state.copyWith(
            hourlyPricingStatus: RequestStatus.success,
            hourlyPricing: hourlyPricing,
          ),
        );
      },
    );
  }
  void clearHourlyPricing() {
    emit(state.copyWith(
      hourlyPricingStatus: RequestStatus.initial,
      hourlyPricing: null,
    ));
  }
}
