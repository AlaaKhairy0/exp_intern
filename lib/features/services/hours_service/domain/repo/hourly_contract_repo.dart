import 'package:dartz/dartz.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/hourly_contarct_success_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/shifts_model.dart';

import '../../data/models/available_day_with_date_model.dart';
import '../../data/models/contract_duration_model.dart';
import '../../data/models/dynamic_hourly_reservation_model.dart';
import '../../data/models/fixed_packages_model.dart';
import '../../data/models/hourly_pricing_model.dart';
import '../../data/models/num_of_visits.dart';
import '../../data/models/num_of_workers.dart';
import '../../data/models/shift_hours_model.dart';
import '../../data/models/time_slot_model.dart';

abstract class HourlyContractRepo {
  Future<Either<Failure, List<ShiftModel>>> getShifts({
    required String serviceId,
  });

  Future<Either<Failure, List<ContractDurationModel>>> getContractDuration({
    required String serviceId,
  });

  Future<Either<Failure, List<NumberOfVisitsModel>>> getNumberOfVisits({
    required String serviceId,
  });

  Future<Either<Failure, List<NumberOfWorkersModel>>> getNumberOfWorkers({
    required String serviceId,
  });

  Future<Either<Failure, List<ShiftHoursModel>>> getShiftHours({
    required String serviceId,
    required int shift,
  });

  Future<Either<Failure, List<TimeSlotModel>>> getTimeSlots({
    required String serviceId,
    required String stepId,
    required int shift,
    required int hours,
  });

  Future<Either<Failure, String>> getArrivalTime({required String timeSlotId});

  Future<Either<Failure, List<AvailableDayWithDateModel>>>
  getAvailableDaysWithDate({
    required String stepId,
    required DynamicHourlyReservationModel requestModel,
  });

  Future<Either<Failure, FixedPackagesModel>> getFixedPackages({
    required String stepId,
    required String nationalityId,
    required int shift,
  });
  Future<Either<Failure, HourlyPricingModel>> getHourlyPricing({
    required String stepId,
    required DynamicHourlyReservationModel requestModel,
  });
  Future<Either<Failure, ContractSuccessModel>> getHourlyContractSuccess({
    required String stepId,
  });
}
