// import 'package:exp_intern_app/features/services/hours_service/domain/repo/hourly_contract_repo.dart';
// import 'package:exp_intern_app/features/services/hours_service/presentation/cubit/hourly_contract_states.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:injectable/injectable.dart';
// import '../../../../../core/utility/request_status_enum.dart';
// import '../../data/models/dynamic_hourly_reservation_model.dart';
// import '../../data/models/time_slot_model.dart';
//
// @injectable
// class HourlyContractCubit extends Cubit<HourlyContractState> {
//   final HourlyContractRepo _repo;
//
//   HourlyContractCubit(this._repo) : super(const HourlyContractState());
//
//   void updateSelectedNationality(
//       String? nationalityId, {
//         required String? stepId,
//       }) {
//     emit(state.copyWith(selectedNationality: nationalityId));
//     _fetchFixedPackagesIfNeeded(stepId);
//   }
//
//   void updateSelectedShift({
//     required dynamic shiftKey,
//     required String serviceId,
//     required String? stepId,
//     bool autoSelectNext = false,
//   }) async {
//     emit(
//       state.copyWith(
//         selectedShift: shiftKey,
//         selectedShiftHour: null,
//         selectedTimeSlotModel: null,
//         filteredPackages: [],
//       ),
//     );
//
//     if (shiftKey != null) {
//       _fetchFixedPackagesIfNeeded(stepId);
//
//       emit(state.copyWith(shiftHoursStatus: RequestStatus.loading));
//       try {
//         final shiftHoursList = await _repo.getShiftHours(
//           serviceId: serviceId,
//           shift: shiftKey,
//         );
//
//         if (shiftHoursList != null) {
//           emit(
//             state.copyWith(
//               shiftHoursStatus: RequestStatus.success,
//               shiftHoursList: shiftHoursList,
//             ),
//           );
//
//           if (autoSelectNext && shiftHoursList.isNotEmpty) {
//             final firstHour = int.tryParse(shiftHoursList.first.key.toString());
//             if (firstHour != null) {
//               updateSelectedShiftHour(
//                 hourKey: firstHour,
//                 serviceId: serviceId,
//                 stepId: stepId,
//                 autoSelectNext: true,
//               );
//             }
//           }
//         } else {
//           emit(state.copyWith(shiftHoursStatus: RequestStatus.error));
//         }
//       } catch (e) {
//         emit(
//           state.copyWith(
//             shiftHoursStatus: RequestStatus.error,
//             errorMessage: e.toString(),
//           ),
//         );
//       }
//     }
//   }
//
//   void updateSelectedShiftHour({
//     required dynamic hourKey,
//     required String serviceId,
//     required String? stepId,
//     bool autoSelectNext = false,
//   }) async {
//     emit(
//       state.copyWith(selectedShiftHour: hourKey, selectedTimeSlotModel: null),
//     );
//
//     if (hourKey != null && state.selectedShift != null && stepId != null) {
//       emit(state.copyWith(timeSlotsStatus: RequestStatus.loading));
//       try {
//         // final timeSlotsList = await _repo.getTimeSlots(
//         //   serviceId: serviceId,
//         //   stepId: stepId,
//         //   shift: state.selectedShift!,
//         //   hours: hourKey,
//         // );
//
//         // if (timeSlotsList != null) {
//         //   emit(
//         //     state.copyWith(
//         //       timeSlotsStatus: RequestStatus.success,
//         //       // timeSlotsList: timeSlotsList,
//         //     ),
//         //   );
//         //
//         //   if (autoSelectNext && timeSlotsList.isNotEmpty) {
//         //     // updateSelectedTimeSlot(timeSlotsList.first);
//         //   } else {
//         //     _filterPackagesLocal();
//         //   }
//         // } else {
//           emit(state.copyWith(timeSlotsStatus: RequestStatus.error));
//
//       } catch (e) {
//         emit(
//           state.copyWith(
//             timeSlotsStatus: RequestStatus.error,
//             errorMessage: e.toString(),
//           ),
//         );
//       }
//     } else {
//       _filterPackagesLocal();
//     }
//   }
//
//   void updateSelectedTimeSlot(TimeSlotModel? slot) {
//     emit(state.copyWith(selectedTimeSlotModel: slot));
//     if (slot?.key != null) {
//       getArrivalTime(timeSlotId: slot!.key!);
//     }
//     _filterPackagesLocal();
//   }
//
//   void updateContractDuration(dynamic durationKey) {
//     emit(state.copyWith(selectedContractDuration: durationKey));
//     _filterPackagesLocal();
//   }
//
//   void _fetchFixedPackagesIfNeeded(String? stepId) {
//     if (state.selectedNationality != null &&
//         state.selectedShift != null &&
//         stepId != null) {
//       getFixedPackages(
//         stepId: stepId,
//       );
//     }
//   }
//
//   void _filterPackagesLocal() {
//     if (state.fixedPackages == null) return;
//     final allPackages = state.fixedPackages!.selectedPackages;
//
//     String? effectiveDuration = state.selectedContractDuration;
//     if (effectiveDuration == null && state.contractDurationList.isNotEmpty) {
//       effectiveDuration =
//         state.contractDurationList.first.key
//       ;
//     }
//
//     final filtered = allPackages.where((package) {
//       final matchesHours =
//           state.selectedShiftHour == null ||
//               package.hoursNumber == state.selectedShiftHour;
//       final matchesTimeSlot =
//           state.selectedTimeSlotModel?.key == null ||
//               package.timeSlotId == state.selectedTimeSlotModel!.key;
//       final matchesDuration =
//           effectiveDuration == null ||
//               package.contractDuration == effectiveDuration;
//
//       return matchesHours && matchesDuration && matchesTimeSlot;
//     }).toList();
//
//     emit(
//       state.copyWith(
//         filteredPackages: filtered,
//         selectedContractDuration: effectiveDuration,
//       ),
//     );
//   }
//
//   Future<void> getShifts({required String serviceId}) async {
//     emit(state.copyWith(shiftsStatus: RequestStatus.loading));
//     try {
//       final shiftsList = await _repo.getShifts(serviceId: serviceId);
//       if (shiftsList != null) {
//         emit(
//           state.copyWith(
//             shiftsStatus: RequestStatus.success,
//             shiftsList: shiftsList,
//           ),
//         );
//       } else {
//         emit(state.copyWith(shiftsStatus: RequestStatus.error));
//       }
//     } catch (e) {
//       emit(
//         state.copyWith(
//           shiftsStatus: RequestStatus.error,
//           errorMessage: e.toString(),
//         ),
//       );
//     }
//   }
//
//   Future<void> getContractDuration({required String serviceId}) async {
//     emit(state.copyWith(contractDurationStatus: RequestStatus.loading));
//     try {
//       final durationList = await _repo.getContractDuration(
//       );
//       if (durationList != null) {
//         emit(
//           state.copyWith(
//             contractDurationStatus: RequestStatus.success,
//             contractDurationList: durationList,
//           ),
//         );
//       } else {
//         emit(state.copyWith(contractDurationStatus: RequestStatus.error));
//       }
//     } catch (e) {
//       emit(
//         state.copyWith(
//           contractDurationStatus: RequestStatus.error,
//           errorMessage: e.toString(),
//         ),
//       );
//     }
//   }
//
//   Future<void> getShiftHours({
//     required String serviceId,
//     required String shift,
//   }) async {
//     emit(state.copyWith(shiftHoursStatus: RequestStatus.loading));
//     try {
//       final shiftHoursList = await _repo.getShiftHours(
//         serviceId: serviceId,
//         shift: shift,
//       );
//       if (shiftHoursList != null) {
//         emit(
//           state.copyWith(
//             shiftHoursStatus: RequestStatus.success,
//             shiftHoursList: shiftHoursList,
//           ),
//         );
//       } else {
//         emit(state.copyWith(shiftHoursStatus: RequestStatus.error));
//       }
//     } catch (e) {
//       emit(
//         state.copyWith(
//           shiftHoursStatus: RequestStatus.error,
//           errorMessage: e.toString(),
//         ),
//       );
//     }
//   }
//
//   // Future<void> getTimeSlots({
//   //   required String serviceId,
//   //   required String stepId,
//   //   required int shift,
//   //   required int hours,
//   // }) async {
//   //   emit(state.copyWith(timeSlotsStatus: RequestStatus.loading));
//   //   try {
//   //     final timeSlotsList = await _repo.getTimeSlots(
//   //       serviceId: serviceId,
//   //       stepId: stepId,
//   //       shift: shift,
//   //       hours: hours,
//   //     );
//   //     if (timeSlotsList != null) {
//   //       emit(
//   //         state.copyWith(
//   //           timeSlotsStatus: RequestStatus.success,
//   //           timeSlotsList: timeSlotsList,
//   //         ),
//   //       );
//   //     } else {
//   //       emit(state.copyWith(timeSlotsStatus: RequestStatus.error));
//   //     }
//   //   } catch (e) {
//   //     emit(
//   //       state.copyWith(
//   //         timeSlotsStatus: RequestStatus.error,
//   //         errorMessage: e.toString(),
//   //       ),
//   //     );
//   //   }
//   // }
//
//   Future<void> getArrivalTime({required String timeSlotId}) async {
//     emit(state.copyWith(arrivalTimeStatus: RequestStatus.loading));
//     try {
//       final arrivalTime = await _repo.getArrivalTime(timeSlotId: timeSlotId);
//       if (arrivalTime != null) {
//         emit(
//           state.copyWith(
//             arrivalTimeStatus: RequestStatus.success,
//             arrivalTime: arrivalTime,
//           ),
//         );
//       } else {
//         emit(state.copyWith(arrivalTimeStatus: RequestStatus.error));
//       }
//     } catch (e) {
//       emit(
//         state.copyWith(
//           arrivalTimeStatus: RequestStatus.error,
//           errorMessage: e.toString(),
//         ),
//       );
//     }
//   }
//
//   Future<void> getFixedPackages({
//     required String stepId,
//   }) async {
//     emit(state.copyWith(fixedPackagesStatus: RequestStatus.loading));
//     try {
//       final fixedPackages = await _repo.getFixedPackages(
//         stepId: stepId,
//
//       );
//       if (fixedPackages != null) {
//         emit(
//           state.copyWith(
//             fixedPackagesStatus: RequestStatus.success,
//             fixedPackages: fixedPackages,
//           ),
//         );
//         _filterPackagesLocal();
//       } else {
//         emit(state.copyWith(fixedPackagesStatus: RequestStatus.error));
//       }
//     } catch (e) {
//       emit(
//         state.copyWith(
//           fixedPackagesStatus: RequestStatus.error,
//           errorMessage: e.toString(),
//         ),
//       );
//     }
//   }
//
//   Future<void> getAvailableDaysWithDate({
//     required DynamicHourlyReservationModel requestModel,
//   }) async {
//     emit(state.copyWith(availableDaysWithDateStatus: RequestStatus.loading));
//     try {
//       final availableDaysWithDate = await _repo.getAvailableDaysWithDate(
//         requestModel: requestModel,
//       );
//       if (availableDaysWithDate != null) {
//         emit(
//           state.copyWith(
//             availableDaysWithDateStatus: RequestStatus.success,
//             availableDaysWithDateList: availableDaysWithDate,
//           ),
//         );
//       } else {
//         emit(state.copyWith(availableDaysWithDateStatus: RequestStatus.error));
//       }
//     } catch (e) {
//       emit(
//         state.copyWith(
//           availableDaysWithDateStatus: RequestStatus.error,
//           errorMessage: e.toString(),
//         ),
//       );
//     }
//   }
//
//   void prepareReservation({required dynamic package, required String serviceId}) {
//     final reservationModel = DynamicHourlyReservationModel(
//       selectedHourlyPricingId: package.selectedHourlyPricingId,
//       serviceId: serviceId,
//       resourceGroupId: state.selectedNationality,
//       empCount: package.employeeNumber,
//       contractDuration: state.selectedContractDuration,
//       visitShift: state.selectedShift,
//       hoursCount: state.selectedShiftHour,
//       timeSlotId: state.selectedTimeSlotModel?.key,
//       weeklyVisits: package.weeklyVisits,
//       days: state.selectedTimeSlotModel?.enableDays?.join(','),
//     );
//     emit(state.copyWith(packageReservationModel: reservationModel));
//   }
//
//   void selectStartDateAndFetchDays({
//     required String formattedDate,
//     required String stepId,
//   }) {
//     if (state.packageReservationModel != null) {
//       final updatedModel = state.packageReservationModel!.copyWith(
//         contractStartDate: formattedDate,
//       );
//       emit(state.copyWith(packageReservationModel: updatedModel));
//       getAvailableDaysWithDate( requestModel: updatedModel);
//     }
//   }
//
//   Future<void> getNumberOfVisits({required String serviceId}) async {
//     emit(state.copyWith(numOfVisitsStatus: RequestStatus.loading));
//     try {
//       final visitsList = await _repo.getNumberOfVisits(
//           // serviceId: serviceId
//       );
//       if (visitsList != null) {
//         emit(
//           state.copyWith(
//             numOfVisitsStatus: RequestStatus.success,
//             numOfVisitsList: visitsList,
//           ),
//         );
//       } else {
//         emit(state.copyWith(numOfVisitsStatus: RequestStatus.error));
//       }
//     } catch (e) {
//       emit(
//         state.copyWith(
//           numOfVisitsStatus: RequestStatus.error,
//           errorMessage: e.toString(),
//         ),
//       );
//     }
//   }
//
//   Future<void> getNumberOfWorkers({required String serviceId}) async {
//     emit(state.copyWith(numOfWorkersStatus: RequestStatus.loading));
//     try {
//       final workersList = await _repo.getNumberOfWorkers(serviceId: serviceId);
//       if (workersList != null) {
//         emit(
//           state.copyWith(
//             numOfWorkersStatus: RequestStatus.success,
//             numOfWorkersList: workersList,
//           ),
//         );
//       } else {
//         emit(state.copyWith(numOfWorkersStatus: RequestStatus.error));
//       }
//     } catch (e) {
//       emit(
//         state.copyWith(
//           numOfWorkersStatus: RequestStatus.error,
//           errorMessage: e.toString(),
//         ),
//       );
//     }
//   }
//
//   Future<void> getHourlyPricing({
//     required DynamicHourlyReservationModel requestModel,
//   }) async {
//     emit(state.copyWith(hourlyPricingStatus: RequestStatus.loading));
//     try {
//       final hourlyPricing = await _repo.getHourlyPricing(
//         requestModel: requestModel,
//       );
//       if (hourlyPricing != null) {
//         emit(
//           state.copyWith(
//             hourlyPricingStatus: RequestStatus.success,
//             hourlyPricing: hourlyPricing,
//           ),
//         );
//       } else {
//         emit(state.copyWith(hourlyPricingStatus: RequestStatus.error));
//       }
//     } catch (e) {
//       emit(
//         state.copyWith(
//           hourlyPricingStatus: RequestStatus.error,
//           errorMessage: e.toString(),
//         ),
//       );
//     }
//   }
//
//   void clearHourlyPricing() {
//     emit(
//       state.copyWith(
//         hourlyPricingStatus: RequestStatus.initial,
//         hourlyPricing: null,
//       ),
//     );
//   }
//
//   Future<void> getHourlyContractSuccess({
//     required String stepId,
//   }) async {
//     emit(state.copyWith(hourlyContractSuccessStatus: RequestStatus.loading));
//     try {
//       final hourlyContractSuccess = await _repo.getHourlyContractSuccess(
//         stepId: stepId,
//       );
//       if (hourlyContractSuccess != null) {
//         emit(
//           state.copyWith(
//             hourlyContractSuccessStatus: RequestStatus.success,
//             hourlyContractSuccess: hourlyContractSuccess,
//           ),
//         );
//       } else {
//         emit(state.copyWith(hourlyContractSuccessStatus: RequestStatus.error));
//       }
//     } catch (e) {
//       emit(
//         state.copyWith(
//           hourlyContractSuccessStatus: RequestStatus.error,
//           errorMessage: e.toString(),
//         ),
//       );
//     }
//   }
// }