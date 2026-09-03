import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';
import 'package:exp_intern_app/core/models/editable_visible_properties.dart';
import 'package:exp_intern_app/features/dynamic_steps/model/steps.dart';
import 'package:exp_intern_app/features/services/hours_service/data/data_source/hourly_contract_data_source.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/available_day_with_date_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/calender_options.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/contract_visits.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/dynamic_hourly_reservation_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/fixed_packages_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/hourly_pricing_model.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/select_package_hourly_post.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/service_setting.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repo/hourly_contract_repo.dart';
import '../models/hourly_contarct_success_model.dart';

@LazySingleton(as: HourlyContractRepo)
class HourlyContractRepoImpl implements HourlyContractRepo {
  final HourlyContractDataSource _dataSource;

  HourlyContractRepoImpl(this._dataSource);

  @override
  Future<List<Item>?> getShifts({
    required String serviceId,
    String? selectedPricingId,
  }) async {
    return await _dataSource.getShifts(
      serviceId: serviceId,
      selectedPricingId: selectedPricingId,
    );
  }

  @override
  Future<List<Item>?> getContractDuration({String? selectedPricingId}) async {
    return await _dataSource.getContractDuration(
      selectedPricingId: selectedPricingId,
    );
  }

  @override
  Future<List<Item>?> getNumberOfVisits({String? selectedPricingId}) async {
    return await _dataSource.getNumberOfVisits(
      selectedPricingId: selectedPricingId,
    );
  }

  @override
  Future<List<Item>?> getNumberOfWorkers({
    required String serviceId,
    String? selectedPricingId,
  }) async {
    return await _dataSource.getNumberOfWorkers(
      serviceId: serviceId,
      selectedPricingId: selectedPricingId,
    );
  }

  @override
  Future<List<Item>?> getShiftHours({
    required String serviceId,
    required String shift,
    String? selectedPricingId,
  }) async {
    return await _dataSource.getShiftHours(
      serviceId: serviceId,
      shift: shift,
      selectedPricingId: selectedPricingId,
    );
  }

  // @override
  // Future<List<TimeSlotModel>?> getTimeSlots({
  //   required String serviceId,
  //   required String stepId,
  //   required int shift,
  //   required int hours,
  // }) async {
  //   return await _dataSource.getTimeSlots(
  //     serviceId: serviceId,
  //     stepId: stepId,
  //     shift: shift,
  //     hours: hours,
  //   );
  // }

  @override
  Future<String?> getArrivalTime({required String timeSlotId}) async {
    return await _dataSource.getArrivalTime(timeSlotId: timeSlotId);
  }

  @override
  Future<List<AvailableDayWithDateModel>?> getAvailableDaysWithDate({
    required DynamicHourlyReservationModel requestModel,
  }) async {
    return await _dataSource.getAvailableDaysWithDate(
      requestModel: requestModel,
    );
  }

  @override
  Future<FixedPackagesModel?> getFixedPackages({required String stepId}) async {
    return await _dataSource.getFixedPackages(stepId: stepId);
  }

  @override
  Future<HourlyPricingModel?> getHourlyPricing({
    required DynamicHourlyReservationModel requestModel,
  }) async {
    return await _dataSource.getHourlyPricing(requestModel: requestModel);
  }

  @override
  Future<ContractSuccessModel?> getHourlyContractSuccess() async {
    return await _dataSource.getHourlyContractSuccess();
  }

  @override
  Future<ActionStep?> savedAddressLocationAction({
    required String savedAddressLocation,
    required String hourlyServiceId,
  }) async {
    return await _dataSource.savedAddressLocationAction(
      savedAddressLocation: savedAddressLocation,
      hourlyServiceId: hourlyServiceId,
    );
  }

  @override
  Future<ActionStep?> getNextFixedPackage({String? selectedPricingId}) async {
    return await _dataSource.getNextFixedPackage(
      selectedPricingId: selectedPricingId,
    );
  }

  @override
  Future<bool> isDesignYourOwnPricingAvailable() async {
    return await _dataSource.isDesignYourOwnPricingAvailable();
  }

  @override
  Future<EditableVisibleProperties?> getEditableVisibleProperties() async {
    return await _dataSource.getEditableVisibleProperties();
  }

  @override
  Future<String?> getShiftArrivalTime({
    String? serviceId,
    String? shift,
  }) async {
    return await _dataSource.getShiftArrivalTime(
      serviceId: serviceId,
      shift: shift,
    );
  }

  @override
  Future<ServiceSettings?> getServiceSettings({String? shift}) async {
    return await _dataSource.getServiceSettings(shift: shift);
  }

  @override
  Future<CalenderOptions?> getCalenderOptions({
    String? serviceId,
    String? visitShift,
  }) async {
    return await _dataSource.getCalenderOptions(
      serviceId: serviceId,
      visitShift: visitShift,
    );
  }

  @override
  Future<List<Datum>> getExpectedVisits({
    required SelectPackageHourlyPost selectPackageHourlyPost,
  }) async {
    return await _dataSource.getExpectedVisits(
      selectPackageHourlyPost: selectPackageHourlyPost,
    );
  }

  @override
  Future<ActionStep?> selectPackage({
    required SelectPackageHourlyPost selectPackageHourlyPost,
  }) async {
    return await _dataSource.selectPackage(
      selectPackageHourlyPost: selectPackageHourlyPost,
    );
  }

  @override
  Future<ActionStep?> createContractAction() async {
    return await _dataSource.createContractAction();
  }

  @override
  Future contactPerson({String? contactNumber}) async {
    return await _dataSource.contactPerson();

  }
}
