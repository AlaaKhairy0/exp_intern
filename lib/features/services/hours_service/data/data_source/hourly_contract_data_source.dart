import 'package:exp_intern_app/features/services/hours_service/data/models/available_day_with_date_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/contract_duration_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/hourly_contarct_success_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/shift_hours_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/shifts_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/time_slot_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/base/base_response_model.dart';
import '../../../../../core/network/api_endpoints.dart';
import '../../../../../core/network/dio_client.dart';
import '../../../../../core/network/error/data_source_error_handler.dart';
import '../models/dynamic_hourly_reservation_model.dart';
import '../models/fixed_packages_model.dart';
import '../models/hourly_pricing_model.dart';
import '../models/num_of_visits.dart';
import '../models/num_of_workers.dart';

abstract class HourlyContractDataSource {
  Future<BaseResponseModel<List<ShiftModel>>> getShifts({
    required String serviceId,
  });

  Future<BaseResponseModel<List<ContractDurationModel>>> getContractDuration({
    required String serviceId,
  });

  Future<BaseResponseModel<List<NumberOfVisitsModel>>> getNumberOfVisits({
    required String serviceId,
  });

  Future<BaseResponseModel<List<NumberOfWorkersModel>>> getNumberOfWorkers({
    required String serviceId,
  });

  Future<BaseResponseModel<List<ShiftHoursModel>>> getShiftHours({
    required String serviceId,
    required int shift,
  });

  Future<BaseResponseModel<List<TimeSlotModel>>> getTimeSlots({
    required String serviceId,
    required String stepId,
    required int shift,
    required int hours,
  });

  Future<BaseResponseModel<String>> getArrivalTime({
    required String timeSlotId,
  });

  Future<BaseResponseModel<List<AvailableDayWithDateModel>>>
  getAvailableDaysWithDate({
    required String stepId,
    required DynamicHourlyReservationModel requestModel,
  });

  Future<BaseResponseModel<FixedPackagesModel>> getFixedPackages({
    required String stepId,
    required String nationalityId,
    required int shift,
  });

  Future<BaseResponseModel<HourlyPricingModel>> getHourlyPricing({
    required String stepId,
    required DynamicHourlyReservationModel requestModel,
  });

  Future<BaseResponseModel<ContractSuccessModel>> getHourlyContractSuccess({
    required String stepId,
  });
}

@LazySingleton(as: HourlyContractDataSource)
class HourlyContractDataSourceImpl implements HourlyContractDataSource {
  final DioClient _dioClient;

  HourlyContractDataSourceImpl(this._dioClient);

  @override
  Future<BaseResponseModel<List<ShiftModel>>> getShifts({
    required String serviceId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.shiftsHourlyContract,
        queryParameters: {'serviceId': serviceId},
      );
      return BaseResponseModel<List<ShiftModel>>.fromJson(
        response.data,
        (json) => (json as List)
            .map((item) => ShiftModel.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<ContractDurationModel>>> getContractDuration({
    required String serviceId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.contractDurationHourlyContract,
        queryParameters: {'serviceId': serviceId},
      );
      return BaseResponseModel<List<ContractDurationModel>>.fromJson(
        response.data,
        (json) => (json as List)
            .map(
              (item) =>
                  ContractDurationModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<NumberOfVisitsModel>>> getNumberOfVisits({
    required String serviceId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.numOfVisitsHourlyContract,
        queryParameters: {'serviceId': serviceId},
      );
      return BaseResponseModel<List<NumberOfVisitsModel>>.fromJson(
        response.data,
        (json) => (json as List)
            .map(
              (item) =>
                  NumberOfVisitsModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<NumberOfWorkersModel>>> getNumberOfWorkers({
    required String serviceId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.numOfWorkersHourlyContract,
        queryParameters: {'serviceId': serviceId},
      );
      return BaseResponseModel<List<NumberOfWorkersModel>>.fromJson(
        response.data,
        (json) => (json as List)
            .map(
              (item) =>
                  NumberOfWorkersModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<ShiftHoursModel>>> getShiftHours({
    required String serviceId,
    required int shift,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.shiftHoursHourlyContract,
        queryParameters: {'serviceId': serviceId, 'shift': shift},
      );
      return BaseResponseModel<List<ShiftHoursModel>>.fromJson(
        response.data,
        (json) => (json as List)
            .map(
              (item) => ShiftHoursModel.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<List<TimeSlotModel>>> getTimeSlots({
    required String serviceId,
    required String stepId,
    required int shift,
    required int hours,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.post(
        ApiEndpoints.timeSlotByServiceId,
        data: {
          'serviceId': serviceId,
          'stepId': stepId,
          'shift': shift,
          'hours': hours,
        },
      );
      return BaseResponseModel<List<TimeSlotModel>>.fromJson(
        response.data,
        (json) => (json as List)
            .map((item) => TimeSlotModel.fromJson(item as Map<String, dynamic>))
            .toList(),
      );
    });
  }

  @override
  Future<BaseResponseModel<String>> getArrivalTime({
    required String timeSlotId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.arrivalTime,
        queryParameters: {'TimeSlotId': timeSlotId},
      );
      return BaseResponseModel<String>.fromJson(
        response.data,
        (json) => json as String,
      );
    });
  }

  @override
  Future<BaseResponseModel<List<AvailableDayWithDateModel>>>
  getAvailableDaysWithDate({
    required String stepId,
    required DynamicHourlyReservationModel requestModel,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.post(
        ApiEndpoints.availableDaysWithDate,
        queryParameters: {'stepId': stepId},
        data: requestModel.toJson(),
      );
      return BaseResponseModel<List<AvailableDayWithDateModel>>.fromJson(
        response.data,
        (json) => json != null && json is List
            ? json
                  .map(
                    (item) => AvailableDayWithDateModel.fromJson(
                      item as Map<String, dynamic>,
                    ),
                  )
                  .toList()
            : [],
      );
    });
  }

  @override
  Future<BaseResponseModel<FixedPackagesModel>> getFixedPackages({
    required String stepId,
    required String nationalityId,
    required int shift,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.fixedPackages,
        queryParameters: {
          'stepId': stepId,
          'nationalityId': nationalityId,
          'shift': shift,
        },
      );
      return BaseResponseModel<FixedPackagesModel>.fromJson(
        response.data,
        (json) => FixedPackagesModel.fromJson(json),
      );
    });
  }

  @override
  Future<BaseResponseModel<HourlyPricingModel>> getHourlyPricing({
    required String stepId,
    required DynamicHourlyReservationModel requestModel,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.post(
        ApiEndpoints.hourlyPricing,
        queryParameters: {'stepId': stepId},
        data: requestModel.toJson(),
      );
      return BaseResponseModel<HourlyPricingModel>.fromJson(
        response.data,
        (json) => HourlyPricingModel.fromJson(json),
      );
    });
  }

  @override
  Future<BaseResponseModel<ContractSuccessModel>> getHourlyContractSuccess({
    required String stepId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.hourlyContractSuccess,
        queryParameters: {'stepId': stepId},
      );
      return BaseResponseModel<ContractSuccessModel>.fromJson(
        response.data,
        (json) => ContractSuccessModel.fromJson(json),
      );
    });
  }
}
