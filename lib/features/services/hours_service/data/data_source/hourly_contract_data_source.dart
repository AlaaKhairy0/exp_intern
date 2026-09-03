import 'dart:convert';

import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/available_day_with_date_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/hourly_contarct_success_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/models/editable_visible_properties.dart';
import '../../../../../core/services/app_services.dart';
import '../../../../../core/utility/api_endpoints.dart';
import '../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../../dynamic_steps/model/steps.dart';
import '../models/calender_options.dart';
import '../models/contract_visits.dart';
import '../models/dynamic_hourly_reservation_model.dart';
import '../models/fixed_packages_model.dart';
import '../models/hourly_pricing_model.dart';
import '../models/select_package_hourly_post.dart';
import '../models/service_setting.dart';

abstract class HourlyContractDataSource {
  Future<List<Item>?> getShifts({
    required String serviceId,
    String? selectedPricingId,
  });

  Future<List<Item>?> getContractDuration({String? selectedPricingId});

  Future<List<Item>?> getNumberOfVisits({String? selectedPricingId});

  Future<List<Item>?> getNumberOfWorkers({
    required String serviceId,
    String? selectedPricingId,
  });

  Future<List<Item>?> getShiftHours({
    required String serviceId,
    required String shift,
    String? selectedPricingId,
  });

  // Future<List<TimeSlotModel>?> getTimeSlots({
  //   required String serviceId,
  //   required String stepId,
  //   required int shift,
  //   required int hours,
  // });

  Future<String?> getArrivalTime({required String timeSlotId});

  Future<List<AvailableDayWithDateModel>?> getAvailableDaysWithDate({
    required DynamicHourlyReservationModel requestModel,
  });

  Future<FixedPackagesModel?> getFixedPackages({required String stepId});

  Future<HourlyPricingModel?> getHourlyPricing({
    required DynamicHourlyReservationModel requestModel,
  });

  Future<ContractSuccessModel?> getHourlyContractSuccess();

  Future<ActionStep?> savedAddressLocationAction({
    required String savedAddressLocation,
    required String hourlyServiceId,
  });

  Future<ActionStep?> getNextFixedPackage({String? selectedPricingId});

  Future<bool> isDesignYourOwnPricingAvailable();

  Future<EditableVisibleProperties?> getEditableVisibleProperties();

  Future<String?> getShiftArrivalTime({String? serviceId, String? shift});

  Future<ServiceSettings?> getServiceSettings({String? shift});

  Future<CalenderOptions?> getCalenderOptions({
    String? serviceId,
    String? visitShift,
  });

  Future<List<Datum>> getExpectedVisits({
    required SelectPackageHourlyPost selectPackageHourlyPost,
  });

  Future<ActionStep?> selectPackage({
    required SelectPackageHourlyPost selectPackageHourlyPost,
  });
  Future<ActionStep?> createContractAction();
  Future contactPerson({String? contactNumber});
}

@LazySingleton(as: HourlyContractDataSource)
class HourlyContractDataSourceImpl implements HourlyContractDataSource {
  @override
  Future<List<Item>?> getShifts({
    required String serviceId,
    String? selectedPricingId,
  }) async {
    var url = selectedPricingId == null
        ? '${ApiEndpoints.shiftsHourlyContract}?serviceId=$serviceId'
        : '${ApiEndpoints.shiftsHourlyContract}?serviceId=$serviceId&selectedPricingId=$selectedPricingId';
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
              .map((item) => Item.fromJson(item as Map<String, dynamic>))
              .toList()
        : null;
  }

  @override
  Future<List<Item>?> getContractDuration({String? selectedPricingId}) async {
    var url = selectedPricingId == null
        ? ApiEndpoints.contractDurationHourlyContract
        : '${ApiEndpoints.contractDurationHourlyContract}?selectedPricingId=$selectedPricingId';
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
              .map((item) => Item.fromJson(item as Map<String, dynamic>))
              .toList()
        : null;
  }

  @override
  Future<List<Item>?> getNumberOfVisits({String? selectedPricingId}) async {
    var url = selectedPricingId == null
        ? ApiEndpoints.numOfVisitsHourlyContract
        : '${ApiEndpoints.numOfVisitsHourlyContract}?selectedPricingId=$selectedPricingId';
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
              .map((item) => Item.fromJson(item as Map<String, dynamic>))
              .toList()
        : null;
  }

  @override
  Future<List<Item>?> getNumberOfWorkers({
    required String serviceId,
    String? selectedPricingId,
  }) async {
    var url = selectedPricingId == null
        ? '${ApiEndpoints.numOfWorkersHourlyContract}?serviceId=$serviceId'
        : '${ApiEndpoints.numOfWorkersHourlyContract}?serviceId=$serviceId&selectedPricingId=$selectedPricingId';
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
              .map((item) => Item.fromJson(item as Map<String, dynamic>))
              .toList()
        : null;
  }

  @override
  Future<List<Item>?> getShiftHours({
    required String serviceId,
    required String shift,
    String? selectedPricingId,
  }) async {
    var url = selectedPricingId == null
        ? '${ApiEndpoints.shiftHoursHourlyContract}?serviceId=$serviceId&shift=$shift'
        : '${ApiEndpoints.shiftHoursHourlyContract}?serviceId=$serviceId&shift=$shift&selectedPricingId=$selectedPricingId';
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
              .map((item) => Item.fromJson(item as Map<String, dynamic>))
              .toList()
        : null;
  }

  // @override
  // Future<List<TimeSlotModel>?> getTimeSlots({
  //   required String serviceId,
  //   required String stepId,
  //   required int shift,
  //   required int hours,
  // }) async {
  //   final responseData = await AppService.callService(
  //     actionType: ActionType.post,
  //     apiName: ApiEndpoints.timeSlotByServiceId,
  //     body: {
  //       'serviceId': serviceId,
  //       'stepId': stepId,
  //       'shift': shift,
  //       'hours': hours,
  //     },
  //   );
  //
  //   return responseData != null
  //       ? (json.decode(responseData) as List)
  //       .map((item) => TimeSlotModel.fromJson(item as Map<String, dynamic>))
  //       .toList()
  //       : null;
  // }

  @override
  Future<String?> getArrivalTime({required String timeSlotId}) async {
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: '${ApiEndpoints.arrivalTime}?TimeSlotId=$timeSlotId',
      body: null,
    );

    return responseData?.replaceAll('"', '');
  }

  @override
  Future<List<AvailableDayWithDateModel>?> getAvailableDaysWithDate({
    required DynamicHourlyReservationModel requestModel,
  }) async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
        '';
    final responseData = await AppService.callService(
      actionType: ActionType.post,
      apiName: '${ApiEndpoints.availableDaysWithDate}?stepId=$stepId',
      body: requestModel.toJson(),
    );

    return responseData != null
        ? (json.decode(responseData) as List)
              .map(
                (item) => AvailableDayWithDateModel.fromJson(
                  item as Map<String, dynamic>,
                ),
              )
              .toList()
        : null;
  }

  @override
  Future<FixedPackagesModel?> getFixedPackages({required String stepId}) async {
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: '${ApiEndpoints.fixedPackages}?stepId=$stepId',
      body: null,
    );

    return responseData != null
        ? FixedPackagesModel.fromJson(json.decode(responseData))
        : null;
  }

  @override
  Future<HourlyPricingModel?> getHourlyPricing({
    required DynamicHourlyReservationModel requestModel,
  }) async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
        '';
    final responseData = await AppService.callService(
      actionType: ActionType.post,
      apiName: '${ApiEndpoints.hourlyPricing}?stepId=$stepId',
      body: requestModel.toJson(),
    );

    return responseData != null
        ? HourlyPricingModel.fromJson(json.decode(responseData))
        : null;
  }

  @override
  Future<ContractSuccessModel?> getHourlyContractSuccess() async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
            '';
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: '${ApiEndpoints.hourlyContractSuccess}?stepId=$stepId',
      body: null,
    );

    return responseData != null
        ? ContractSuccessModel.fromJson(json.decode(responseData))
        : null;
  }

  @override
  Future<ActionStep?> savedAddressLocationAction({
    required String savedAddressLocation,
    required String hourlyServiceId,
  }) async {
    final details = BlocProvider.of<DynamicStepCubit>(
      Get.context!,
      listen: false,
    ).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
        '';
    final url =
        '${details?.controller}/${details?.action}?hourlyServiceId=$hourlyServiceId&selectedLocationId=$savedAddressLocation&stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<ActionStep?> getNextFixedPackage({String? selectedPricingId}) async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
        '';
    var result = await AppService.callService(
      actionType:
          BlocProvider.of<DynamicStepCubit>(
                Get.context!,
                listen: false,
              ).actionStep.stepDetailsVm!.httpMethod!.toLowerCase() ==
              ActionType.post.name
          ? ActionType.post
          : ActionType.get,
      apiName:
          '${BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm!.controller}/${BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm!.action}?selectedPricingId=$selectedPricingId&stepId=$stepId',
      body: null,
    );

    return result != null ? ActionStep.fromJson(json.decode(result)) : null;
  }

  @override
  Future<bool> isDesignYourOwnPricingAvailable() async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
        '';
    var result = await AppService.callService(
      actionType: ActionType.get,
      apiName:
          'api/HourlyContract/IsDesignYourOwnPricingAvailable?stepId=$stepId',
      body: null,
    );

    return result != null
        ? jsonDecode(result).toLowerCase() == 'true'
              ? true
              : false
        : false;
  }

  @override
  Future<EditableVisibleProperties?> getEditableVisibleProperties() async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
        '';
    var result = await AppService.callService(
      actionType: ActionType.get,
      apiName: 'HourlyContract/SelectPacakgeSettings?stepId=$stepId',
      body: null,
    );

    return result != null
        ? EditableVisibleProperties.fromJson(json.decode(result))
        : EditableVisibleProperties(
            editableProperties: [],
            visableProperties: [],
          );
  }

  @override
  Future<String?> getShiftArrivalTime({
    String? serviceId,
    String? shift,
  }) async {
    var result = await AppService.callService(
      actionType: ActionType.get,
      apiName: 'Service/ShiftArrivalTime?serviceId=$serviceId&shift=$shift',
      body: null,
    );

    return result;
  }

  @override
  Future<ServiceSettings?> getServiceSettings({String? shift}) async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
        '';
    var result = await AppService.callService(
      actionType: ActionType.get,
      apiName: 'HourlyContract/GetServiceSettings?stepId=$stepId&shift=$shift',
      body: null,
    );

    return result != null
        ? ServiceSettings.fromJson(json.decode(result))
        : null;
  }

  @override
  Future<CalenderOptions?> getCalenderOptions({
    String? serviceId,
    String? visitShift,
  }) async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
        '';
    var result = await AppService.callService(
      actionType: ActionType.get,
      apiName:
          "api/HourlyContract/CalenderOptions?visitShift=$visitShift&serviceId=$serviceId&stepId=$stepId",
      body: null,
    );

    return result != null ? CalenderOptions.fromJson(jsonDecode(result)) : null;
  }

  @override
  Future<List<Datum>> getExpectedVisits({
    required SelectPackageHourlyPost selectPackageHourlyPost,
  }) async {
    var result = await AppService.callService(
      actionType: ActionType.post,
      apiName: "HourlyContract/GetExpectedHourlyVisits",
      body: selectPackageHourlyPost,
    );

    return result != null
        ? (List<Datum>.from(json.decode(result).map((x) => Datum.fromJson(x))))
        : [];
  }

  @override
  Future<ActionStep?> selectPackage({
    required SelectPackageHourlyPost selectPackageHourlyPost,
  }) async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
        '';
    var result = await AppService.callService(
      actionType:
          BlocProvider.of<DynamicStepCubit>(
                Get.context!,
                listen: false,
              ).actionStep.stepDetailsVm!.httpMethod!.toLowerCase() ==
              ActionType.post.name
          ? ActionType.post
          : ActionType.get,
      apiName:
          '${BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm!.controller}/${BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm!.action}?stepId=$stepId',
      body: selectPackageHourlyPost,
    );

    return result != null ? ActionStep.fromJson(jsonDecode(result)) : null;
  }

  @override
  Future<ActionStep?> createContractAction() async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
            '';
    var result = await AppService.callService(
        actionType:
        BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
            .actionStep
            .stepDetailsVm!
            .httpMethod!
            .toLowerCase() ==
            ActionType.post.name
            ? ActionType.post
            : ActionType.get,
        apiName:
        '${BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm!.controller}/${BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm!.action}?stepId=$stepId',
        body: null);

    return result != null ? ActionStep.fromJson(jsonDecode(result)) : null;
  }

  @override
  Future contactPerson({String? contactNumber}) async {
    final stepId =
        BlocProvider.of<DynamicStepCubit>(
          Get.context!,
          listen: false,
        ).firstStep.stepId ??
            '';
    var result = await AppService.callService(
        actionType: ActionType.post,
        apiName:
        'HourlyContract/ContactPerson?contactNumber=$contactNumber&stepId=$stepId',
        body: null);

    return result;
  }
}
