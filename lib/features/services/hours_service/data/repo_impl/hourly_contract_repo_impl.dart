import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';
import 'package:exp_intern_app/features/services/hours_service/data/data_source/hourly_contract_data_source.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/available_day_with_date_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/dynamic_hourly_reservation_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/fixed_packages_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/hourly_pricing_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/num_of_workers.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/shift_hours_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/shifts_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/time_slot_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/network/error/exception.dart';
import '../../../../../core/network/error/repo_error_handler.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../domain/repo/hourly_contract_repo.dart';
import '../models/contract_duration_model.dart';
import '../models/hourly_contarct_success_model.dart';
import '../models/num_of_visits.dart';

@LazySingleton(as: HourlyContractRepo)
class HourlyContractRepoImpl implements HourlyContractRepo {
  final HourlyContractDataSource _dataSource;

  HourlyContractRepoImpl(this._dataSource);

  @override
  Future<Either<Failure, List<ShiftModel>>> getShifts({
    required String serviceId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getShifts(serviceId: serviceId);

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<ContractDurationModel>>> getContractDuration({
    required String serviceId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getContractDuration(
        serviceId: serviceId,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<NumberOfVisitsModel>>> getNumberOfVisits({
    required String serviceId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getNumberOfVisits(
        serviceId: serviceId,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<NumberOfWorkersModel>>> getNumberOfWorkers({
    required String serviceId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getNumberOfWorkers(
        serviceId: serviceId,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<ShiftHoursModel>>> getShiftHours({
    required String serviceId,
    required int shift,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getShiftHours(
        serviceId: serviceId,
        shift: shift,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<TimeSlotModel>>> getTimeSlots({
    required String serviceId,
    required String stepId,
    required int shift,
    required int hours,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getTimeSlots(
        serviceId: serviceId,
        stepId: stepId,
        shift: shift,
        hours: hours,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, String>> getArrivalTime({required String timeSlotId}) {
    return repositoryHandler(() async {
      final response = await _dataSource.getArrivalTime(timeSlotId: timeSlotId);

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<AvailableDayWithDateModel>>>
  getAvailableDaysWithDate({
    required String stepId,
    required DynamicHourlyReservationModel requestModel,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getAvailableDaysWithDate(
        stepId: stepId,
        requestModel: requestModel,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, FixedPackagesModel>> getFixedPackages({
    required String stepId,
    required String nationalityId,
    required int shift,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getFixedPackages(
        stepId: stepId,
        nationalityId: nationalityId,
        shift: shift,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, HourlyPricingModel>> getHourlyPricing({
    required String stepId,
    required DynamicHourlyReservationModel requestModel,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getHourlyPricing(
        stepId: stepId,
        requestModel: requestModel,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, ContractSuccessModel>> getHourlyContractSuccess({
    required String stepId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getHourlyContractSuccess(
        stepId: stepId,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }
}
