import 'package:exp_intern_app/features/services/hours_service/data/models/available_day_with_date_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/fixed_packages_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/num_of_workers.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/shift_hours_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/shifts_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/contract_duration_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/time_slot_model.dart';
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

  final RequestStatus hourlyPricingStatus;
  final HourlyPricingModel? hourlyPricing;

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
    this.filteredPackages = const [],
    this.hourlyPricingStatus = RequestStatus.initial,
    this.hourlyPricing,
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
    RequestStatus? hourlyPricingStatus,
    HourlyPricingModel? hourlyPricing,
    String? errorMessage,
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
      hourlyPricingStatus: hourlyPricingStatus ?? this.hourlyPricingStatus,
      hourlyPricing: hourlyPricing ?? this.hourlyPricing,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
