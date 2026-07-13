import 'package:exp_intern_app/features/services/hours_service/domain/repo/hourly_contract_repo.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/cubit/hourly_contract_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/base/request_status_enum.dart';
import '../../data/models/dynamic_hourly_reservation_model.dart';
import '../../data/models/time_slot_model.dart';

@injectable
class HourlyContractCubit extends Cubit<HourlyContractState> {
  final HourlyContractRepo _repo;

  HourlyContractCubit(this._repo) : super(const HourlyContractState());

  void updateSelectedNationality(
    String? nationalityId, {
    required String? stepId,
  }) {
    emit(state.copyWith(selectedNationality: nationalityId));
    _fetchFixedPackagesIfNeeded(stepId);
  }

  void updateSelectedShift({
    required dynamic shiftKey,
    required String serviceId,
    required String? stepId,
    bool autoSelectNext = false,
  }) async {
    emit(
      state.copyWith(
        selectedShift: shiftKey,
        selectedShiftHour: null,
        selectedTimeSlotModel: null,
        filteredPackages: [],
      ),
    );

    if (shiftKey != null) {
      _fetchFixedPackagesIfNeeded(stepId);

      emit(state.copyWith(shiftHoursStatus: RequestStatus.loading));
      final result = await _repo.getShiftHours(
        serviceId: serviceId,
        shift: shiftKey,
      );
      result.fold(
        (failure) => emit(
          state.copyWith(
            shiftHoursStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (shiftHoursList) {
          emit(
            state.copyWith(
              shiftHoursStatus: RequestStatus.success,
              shiftHoursList: shiftHoursList,
            ),
          );

          if (autoSelectNext && shiftHoursList.isNotEmpty) {
            final firstHour = int.tryParse(shiftHoursList.first.key.toString());
            if (firstHour != null) {
              updateSelectedShiftHour(
                hourKey: firstHour,
                serviceId: serviceId,
                stepId: stepId,
                autoSelectNext: true,
              );
            }
          }
        },
      );
    }
  }

  void updateSelectedShiftHour({
    required dynamic hourKey,
    required String serviceId,
    required String? stepId,
    bool autoSelectNext = false,
  }) async {
    emit(
      state.copyWith(selectedShiftHour: hourKey, selectedTimeSlotModel: null),
    );

    if (hourKey != null && state.selectedShift != null && stepId != null) {
      emit(state.copyWith(timeSlotsStatus: RequestStatus.loading));
      final result = await _repo.getTimeSlots(
        serviceId: serviceId,
        stepId: stepId,
        shift: state.selectedShift!,
        hours: hourKey,
      );
      result.fold(
        (failure) => emit(
          state.copyWith(
            timeSlotsStatus: RequestStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (timeSlotsList) {
          emit(
            state.copyWith(
              timeSlotsStatus: RequestStatus.success,
              timeSlotsList: timeSlotsList,
            ),
          );

          if (autoSelectNext && timeSlotsList.isNotEmpty) {
            updateSelectedTimeSlot(timeSlotsList.first);
          } else {
            _filterPackagesLocal();
          }
        },
      );
    } else {
      _filterPackagesLocal();
    }
  }

  void updateSelectedTimeSlot(TimeSlotModel? slot) {
    emit(state.copyWith(selectedTimeSlotModel: slot));
    if (slot?.key != null) {
      getArrivalTime(timeSlotId: slot!.key!);
    }
    _filterPackagesLocal();
  }

  void updateContractDuration(dynamic durationKey) {
    emit(state.copyWith(selectedContractDuration: durationKey));
    _filterPackagesLocal();
  }

  void _fetchFixedPackagesIfNeeded(String? stepId) {
    if (state.selectedNationality != null &&
        state.selectedShift != null &&
        stepId != null) {
      getFixedPackages(
        stepId: stepId,
        nationalityId: state.selectedNationality!,
        shift: state.selectedShift!,
      );
    }
  }

  void _filterPackagesLocal() {
    if (state.fixedPackages == null) return;
    final allPackages = state.fixedPackages!.selectedPackages;

    int? effectiveDuration = state.selectedContractDuration;
    if (effectiveDuration == null && state.contractDurationList.isNotEmpty) {
      effectiveDuration = int.tryParse(
        state.contractDurationList.first.key.toString(),
      );
    }

    final filtered = allPackages.where((package) {
      final matchesHours =
          state.selectedShiftHour == null ||
          package.hoursNumber == state.selectedShiftHour;
      final matchesTimeSlot =
          state.selectedTimeSlotModel?.key == null ||
          package.timeSlotId == state.selectedTimeSlotModel!.key;
      final matchesDuration =
          effectiveDuration == null ||
          package.contractDuration == effectiveDuration;

      return matchesHours && matchesDuration && matchesTimeSlot;
    }).toList();

    emit(
      state.copyWith(
        filteredPackages: filtered,
        selectedContractDuration: effectiveDuration,
      ),
    );
  }

  Future<void> getShifts({required String serviceId}) async {
    emit(state.copyWith(shiftsStatus: RequestStatus.loading));
    final result = await _repo.getShifts(serviceId: serviceId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          shiftsStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (shiftsList) => emit(
        state.copyWith(
          shiftsStatus: RequestStatus.success,
          shiftsList: shiftsList,
        ),
      ),
    );
  }

  Future<void> getContractDuration({required String serviceId}) async {
    emit(state.copyWith(contractDurationStatus: RequestStatus.loading));
    final result = await _repo.getContractDuration(serviceId: serviceId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          contractDurationStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (durationList) => emit(
        state.copyWith(
          contractDurationStatus: RequestStatus.success,
          contractDurationList: durationList,
        ),
      ),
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
      (failure) => emit(
        state.copyWith(
          shiftHoursStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (shiftHoursList) => emit(
        state.copyWith(
          shiftHoursStatus: RequestStatus.success,
          shiftHoursList: shiftHoursList,
        ),
      ),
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
      (failure) => emit(
        state.copyWith(
          timeSlotsStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (timeSlotsList) => emit(
        state.copyWith(
          timeSlotsStatus: RequestStatus.success,
          timeSlotsList: timeSlotsList,
        ),
      ),
    );
  }

  Future<void> getArrivalTime({required String timeSlotId}) async {
    emit(state.copyWith(arrivalTimeStatus: RequestStatus.loading));
    final result = await _repo.getArrivalTime(timeSlotId: timeSlotId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          arrivalTimeStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (arrivalTime) => emit(
        state.copyWith(
          arrivalTimeStatus: RequestStatus.success,
          arrivalTime: arrivalTime,
        ),
      ),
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
      (failure) => emit(
        state.copyWith(
          fixedPackagesStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (fixedPackages) {
        emit(
          state.copyWith(
            fixedPackagesStatus: RequestStatus.success,
            fixedPackages: fixedPackages,
          ),
        );
        _filterPackagesLocal();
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
      (failure) => emit(
        state.copyWith(
          availableDaysWithDateStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (availableDaysWithDate) => emit(
        state.copyWith(
          availableDaysWithDateStatus: RequestStatus.success,
          availableDaysWithDateList: availableDaysWithDate,
        ),
      ),
    );
  }

  void prepareReservation({required var package, required String serviceId}) {
    final reservationModel = DynamicHourlyReservationModel(
      selectedHourlyPricingId: package.selectedHourlyPricingId,
      serviceId: serviceId,
      resourceGroupId: state.selectedNationality,
      empCount: package.employeeNumber,
      contractDuration: state.selectedContractDuration,
      visitShift: state.selectedShift,
      hoursCount: state.selectedShiftHour,
      timeSlotId: state.selectedTimeSlotModel?.key,
      weeklyVisits: package.weeklyVisits,
      days: state.selectedTimeSlotModel?.enableDays?.join(','),
    );
    emit(state.copyWith(packageReservationModel: reservationModel));
  }

  void selectStartDateAndFetchDays({
    required String formattedDate,
    required String stepId,
  }) {
    if (state.packageReservationModel != null) {
      final updatedModel = state.packageReservationModel!.copyWith(
        contractStartDate: formattedDate,
      );
      emit(state.copyWith(packageReservationModel: updatedModel));
      getAvailableDaysWithDate(stepId: stepId, requestModel: updatedModel);
    }
  }

  Future<void> getNumberOfVisits({required String serviceId}) async {
    emit(state.copyWith(numOfVisitsStatus: RequestStatus.loading));
    final result = await _repo.getNumberOfVisits(serviceId: serviceId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          numOfVisitsStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (visitsList) => emit(
        state.copyWith(
          numOfVisitsStatus: RequestStatus.success,
          numOfVisitsList: visitsList,
        ),
      ),
    );
  }

  Future<void> getNumberOfWorkers({required String serviceId}) async {
    emit(state.copyWith(numOfWorkersStatus: RequestStatus.loading));
    final result = await _repo.getNumberOfWorkers(serviceId: serviceId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          numOfWorkersStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (workersList) => emit(
        state.copyWith(
          numOfWorkersStatus: RequestStatus.success,
          numOfWorkersList: workersList,
        ),
      ),
    );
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
      (failure) => emit(
        state.copyWith(
          hourlyPricingStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (hourlyPricing) => emit(
        state.copyWith(
          hourlyPricingStatus: RequestStatus.success,
          hourlyPricing: hourlyPricing,
        ),
      ),
    );
  }

  void clearHourlyPricing() {
    emit(
      state.copyWith(
        hourlyPricingStatus: RequestStatus.initial,
        hourlyPricing: null,
      ),
    );
  }

  Future<void> getHourlyContractSuccess({
    required String stepId,
  }) async {
    emit(state.copyWith(hourlyContractSuccessStatus: RequestStatus.loading));
    final result = await _repo.getHourlyContractSuccess(
      stepId: stepId,
    );
    result.fold(
          (failure) => emit(
        state.copyWith(
          hourlyContractSuccessStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
          (hourlyContractSuccess) => emit(
        state.copyWith(
          hourlyContractSuccessStatus: RequestStatus.success,
          hourlyContractSuccess: hourlyContractSuccess,
        ),
      ),
    );
  }
}
