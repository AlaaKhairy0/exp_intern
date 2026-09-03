import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';

import '../../../../../core/models/editable_visible_properties.dart';
import '../../../../dynamic_steps/model/steps.dart';
import '../../data/models/available_day_with_date_model.dart';
import '../../data/models/calender_options.dart';
import '../../data/models/contract_duration_model.dart';
import '../../data/models/contract_visits.dart';
import '../../data/models/dynamic_hourly_reservation_model.dart';
import '../../data/models/fixed_packages_model.dart';
import '../../data/models/hourly_pricing_model.dart';
import '../../data/models/hourly_contarct_success_model.dart';
import '../../data/models/num_of_visits.dart';
import '../../data/models/num_of_workers.dart';
import '../../data/models/select_package_hourly_post.dart';
import '../../data/models/service_setting.dart';
import '../../data/models/shift_hours_model.dart';
import '../../data/models/shifts_model.dart';
import '../../data/models/time_slot_model.dart';

abstract class HourlyContractRepo {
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
  Future<List<Datum>> getExpectedVisits(
      {required SelectPackageHourlyPost selectPackageHourlyPost});
  Future<ActionStep?> selectPackage(
      {required SelectPackageHourlyPost selectPackageHourlyPost});
  Future<ActionStep?> createContractAction();
  Future contactPerson({String? contactNumber});
}
