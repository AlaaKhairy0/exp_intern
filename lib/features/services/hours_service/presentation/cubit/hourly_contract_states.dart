import 'package:exp_intern_app/features/services/hours_service/data/models/available_day_with_date_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/fixed_packages_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/hourly_contarct_success_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/num_of_workers.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/shift_hours_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/shifts_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/contract_duration_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/time_slot_model.dart';
import '../../data/models/dynamic_hourly_reservation_model.dart';
import '../../data/models/hourly_pricing_model.dart';
import '../../data/models/num_of_visits.dart';
import '../../../../../core/base/request_status_enum.dart';
import '../../data/models/selected_package_model.dart';

class HourlyContractState {
  final RequestStatus shiftsStatus;
  final List<ShiftModel> shiftsList;

  final RequestStatus shiftHoursStatus;
  final List<ShiftHoursModel> shiftHoursList;

  final RequestStatus timeSlotsStatus;
  final List<TimeSlotModel> timeSlotsList;

  final RequestStatus contractDurationStatus;
  final List<ContractDurationModel> contractDurationList;

  final RequestStatus numOfVisitsStatus;
  final List<NumberOfVisitsModel> numOfVisitsList;

  final RequestStatus numOfWorkersStatus;
  final List<NumberOfWorkersModel> numOfWorkersList;

  final RequestStatus arrivalTimeStatus;
  final String arrivalTime;

  final RequestStatus availableDaysWithDateStatus;
  final List<AvailableDayWithDateModel> availableDaysWithDateList;

  final RequestStatus fixedPackagesStatus;
  final FixedPackagesModel? fixedPackages;
  final List<SelectedPackageModel> filteredPackages;
  final String? selectedNationality;
  final int? selectedShift;
  final int? selectedShiftHour;
  final TimeSlotModel? selectedTimeSlotModel;
  final int? selectedContractDuration;
  final DynamicHourlyReservationModel? packageReservationModel;

  final RequestStatus hourlyPricingStatus;
  final HourlyPricingModel? hourlyPricing;

  final RequestStatus hourlyContractSuccessStatus;
  final ContractSuccessModel? hourlyContractSuccess;

  final String? errorMessage;

  const HourlyContractState({
    this.shiftsStatus = RequestStatus.initial,
    this.shiftsList = const [],
    this.shiftHoursStatus = RequestStatus.initial,
    this.shiftHoursList = const [],
    this.timeSlotsStatus = RequestStatus.initial,
    this.timeSlotsList = const [],
    this.contractDurationStatus = RequestStatus.initial,
    this.contractDurationList = const [],
    this.numOfVisitsStatus = RequestStatus.initial,
    this.numOfVisitsList = const [],
    this.numOfWorkersStatus = RequestStatus.initial,
    this.numOfWorkersList = const [],
    this.arrivalTimeStatus = RequestStatus.initial,
    this.arrivalTime = '',
    this.availableDaysWithDateStatus = RequestStatus.initial,
    this.availableDaysWithDateList = const [],
    this.fixedPackagesStatus = RequestStatus.initial,
    this.fixedPackages,
    this.selectedNationality,
    this.selectedShift,
    this.selectedShiftHour,
    this.selectedTimeSlotModel,
    this.selectedContractDuration,
    this.packageReservationModel,
    this.filteredPackages = const [],
    this.hourlyPricingStatus = RequestStatus.initial,
    this.hourlyPricing,
    this.hourlyContractSuccessStatus = RequestStatus.initial,
    this.hourlyContractSuccess,
    this.errorMessage,
  });

  HourlyContractState copyWith({
    RequestStatus? shiftsStatus,
    List<ShiftModel>? shiftsList,
    RequestStatus? shiftHoursStatus,
    List<ShiftHoursModel>? shiftHoursList,
    RequestStatus? timeSlotsStatus,
    List<TimeSlotModel>? timeSlotsList,
    RequestStatus? contractDurationStatus,
    List<ContractDurationModel>? contractDurationList,
    RequestStatus? numOfVisitsStatus,
    RequestStatus? numOfWorkersStatus,
    List<NumberOfWorkersModel>? numOfWorkersList,
    List<NumberOfVisitsModel>? numOfVisitsList,
    RequestStatus? arrivalTimeStatus,
    String? arrivalTime,
    RequestStatus? availableDaysWithDateStatus,
    List<AvailableDayWithDateModel>? availableDaysWithDateList,
    RequestStatus? fixedPackagesStatus,
    FixedPackagesModel? fixedPackages,
    List<SelectedPackageModel>? filteredPackages,
    String? selectedNationality,
    int? selectedShift,
    int? selectedShiftHour,
    TimeSlotModel? selectedTimeSlotModel,
    int? selectedContractDuration,
    DynamicHourlyReservationModel? packageReservationModel,
    RequestStatus? hourlyPricingStatus,
    HourlyPricingModel? hourlyPricing,
    String? errorMessage,
    RequestStatus? hourlyContractSuccessStatus,
    ContractSuccessModel? hourlyContractSuccess,
  }) {
    return HourlyContractState(
      shiftsStatus: shiftsStatus ?? this.shiftsStatus,
      shiftsList: shiftsList ?? this.shiftsList,
      shiftHoursStatus: shiftHoursStatus ?? this.shiftHoursStatus,
      shiftHoursList: shiftHoursList ?? this.shiftHoursList,
      timeSlotsStatus: timeSlotsStatus ?? this.timeSlotsStatus,
      timeSlotsList: timeSlotsList ?? this.timeSlotsList,
      contractDurationStatus:
          contractDurationStatus ?? this.contractDurationStatus,
      contractDurationList: contractDurationList ?? this.contractDurationList,
      numOfVisitsStatus: numOfVisitsStatus ?? this.numOfVisitsStatus,
      numOfVisitsList: numOfVisitsList ?? this.numOfVisitsList,
      numOfWorkersStatus: numOfWorkersStatus ?? this.numOfWorkersStatus,
      numOfWorkersList: numOfWorkersList ?? this.numOfWorkersList,
      arrivalTimeStatus: arrivalTimeStatus ?? this.arrivalTimeStatus,
      arrivalTime: arrivalTime ?? this.arrivalTime,
      availableDaysWithDateStatus:
          availableDaysWithDateStatus ?? this.availableDaysWithDateStatus,
      availableDaysWithDateList:
          availableDaysWithDateList ?? this.availableDaysWithDateList,
      fixedPackagesStatus: fixedPackagesStatus ?? this.fixedPackagesStatus,
      fixedPackages: fixedPackages ?? this.fixedPackages,
      filteredPackages: filteredPackages ?? this.filteredPackages,
      selectedNationality: selectedNationality ?? this.selectedNationality,
      selectedShift: selectedShift ?? this.selectedShift,
      selectedShiftHour: selectedShiftHour ?? this.selectedShiftHour,
      selectedTimeSlotModel:
          selectedTimeSlotModel ?? this.selectedTimeSlotModel,
      selectedContractDuration:
          selectedContractDuration ?? this.selectedContractDuration,
      packageReservationModel:
          packageReservationModel ?? this.packageReservationModel,
      hourlyPricingStatus: hourlyPricingStatus ?? this.hourlyPricingStatus,
      hourlyPricing: hourlyPricing ?? this.hourlyPricing,
      hourlyContractSuccessStatus:
          hourlyContractSuccessStatus ?? this.hourlyContractSuccessStatus,
      hourlyContractSuccess:
          hourlyContractSuccess ?? this.hourlyContractSuccess,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
