import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../../../core/components/alert/custom_alert_message.dart';
import '../../../../../../core/components/alert/custom_alert_option.dart';
import '../../../../../../core/components/alert/custom_alert_select_item.dart';
import '../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../core/cubits/loading_cubit/loading_cubit.dart';
import '../../../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../../../core/cubits/selectitems_cubit/selectitems_cubit.dart';
import '../../../../../../core/di/injection.dart';
import '../../../../../../core/helper/custom_select_item_validator.dart';
import '../../../../../../core/helper/show_toast.dart';
import '../../../../../../core/models/editable_visible_properties.dart';
import '../../../../../../core/routes/routes.dart';
import '../../../../../../core/utility/all_app_words.dart';
import '../../../../../../core/utility/app_setting.dart';
import '../../../../../../core/utility/app_theme.dart';
import '../../../../../../core/utility/enums.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../../../resource_group/domain/repo/resource_group_repo.dart';
import '../../../data/models/available_day_with_date_model.dart';
import '../../../data/models/calender_options.dart';
import '../../../data/models/dynamic_hourly_reservation_model.dart';
import '../../../data/models/selected_package_model.dart';
import '../../../data/models/service_setting.dart';
import '../../../domain/repo/hourly_contract_repo.dart';
import '../../data/hourly_global_data.dart';
import '../fixed_package_second_step/fixed_package_second_screen.dart';
import 'fixed_package_first_step_screen.dart';

class FixedPackageFirstStepData {
  List<Item> durationNumList = [];
  List<Item> durationNumListTemp = [];
  List<Item> visitNumList = [];
  List<Item> visitNumListTemp = [];
  List<Item>? serviceShiftsList;
  List<Item>? workerNumList;
  List<Item>? hoursNumListMain = [];
  List<Item>? hoursNumList = [];
  List<Item>? resourceGroup;
  CalenderOptions? calenderOptions;
  List<String>? editableProperties;
  late Map<String, bool> resourceGroupName;
  late Map<String, bool> employeeNumberName;
  late Map<String, bool> contractDuration;
  late Map<String, bool> visitShiftName;
  late Map<String, bool> hoursNumberName;
  late Map<String, bool> weeklyVisitName;

  final HourlyContractRepo _hourlyContractRepo = instance<HourlyContractRepo>();
  final ResourceGroupRepo _resourceGroupRepo = instance<ResourceGroupRepo>();

  CreateFixedFirstStep? createFixedFirstStep;
  final Loading loading = Loading();
  GenericCubit<bool> showCalenderDaysCubit = GenericCubit<bool>(data: false);
  GenericCubit<bool> showSelectDateCubit = GenericCubit<bool>(data: false);
  GenericCubit<bool> showDurationAndNumOfVisitCubit =
      GenericCubit<bool>(data: false);
  GenericCubit<bool> showNumOfVisitCubit = GenericCubit<bool>(data: false);
  GenericCubit<bool> showNumOfHoursCubit = GenericCubit<bool>(data: false);
  GenericCubit<bool> checkUserSelectTimeCubit = GenericCubit<bool>(data: false);
  GenericCubit<ServiceSettings?> showInputDataTimeCubit = GenericCubit();
  GenericCubit<String> getArrivalTimeCubit = GenericCubit<String>();
  final SelectitemsCubit resourceGroupItemsCubit =
      SelectitemsCubit(errorText: ErrorMessage.nationality.tr);
  final SelectitemsCubit durationNumListCubit =
      SelectitemsCubit(errorText: ErrorMessage.duration.tr);
  final SelectitemsCubit visitNumListCubit =
      SelectitemsCubit(errorText: ErrorMessage.visitnumber.tr);
  final SelectitemsCubit workerNumListCubit =
      SelectitemsCubit(errorText: ErrorMessage.worker.tr);
  final SelectitemsCubit shiftCubit =
      SelectitemsCubit(errorText: ErrorMessage.shift.tr);
  final SelectitemsCubit hoursNumListCubit =
      SelectitemsCubit(errorText: ErrorMessage.houre.tr);
  final SelectitemsCubit selectDateCubit =
      SelectitemsCubit(errorText: ErrorMessage.firstvisitdate.tr);
  DynamicHourlyReservationModel availableDaysPost = DynamicHourlyReservationModel();
  ServiceSettings? serviceSettings = ServiceSettings();

  initData() async {
    createFixedFirstStep = hourlyGlobalData.createFixedFirstStep;
    if (createFixedFirstStep == null) {
      hourlyGlobalData.packageType = PackageType.CreatePackage;
      createFixedFirstStep = CreateFixedFirstStep(
        serviceId: hourlyGlobalData.serviceId,
        editableVisibleProperties: EditableVisibleProperties(),
      );
    }

    await getData(
        selectedPackage: createFixedFirstStep!.selectedPackage,
        serviceId: createFixedFirstStep!.serviceId,
        selectedPricingId: createFixedFirstStep!.packageId,
        editableVisibleProperties:
            createFixedFirstStep!.editableVisibleProperties);
  }

  getData(
      {SelectedPackageModel? selectedPackage,
      String? serviceId,
      String? selectedPricingId,
      EditableVisibleProperties? editableVisibleProperties}) async {
    loading.show;

    if (hourlyGlobalData.packageType == PackageType.CreatePackage) {
      editableVisibleProperties!.editableProperties = [
        "ResourceGroupId",
        // "HoursNumber",
        // "WeeklyVisits",
        // "ContractDuration",
        "VisitShift",
        "EmployeeNumber"
      ];
      editableVisibleProperties.visableProperties = [
        "ResourceGroupId",
        "HoursNumber",
        "WeeklyVisits",
        "ContractDuration",
        "VisitShift",
        "EmployeeNumber"
      ];
    }

    await checkEditableVisibleProperties(
        editableVisibleProperties: editableVisibleProperties);
    workerNumList = await _hourlyContractRepo.getNumberOfWorkers(
        serviceId: serviceId!, selectedPricingId: selectedPricingId);
    workerNumListCubit.loadData(workerNumList);
    visitNumListTemp = (await _hourlyContractRepo.getNumberOfVisits(
        selectedPricingId: selectedPricingId))!;
    durationNumListTemp = (await _hourlyContractRepo.getContractDuration(
        selectedPricingId: selectedPricingId))!;
    serviceShiftsList = await _hourlyContractRepo.getShifts(
        serviceId: serviceId, selectedPricingId: selectedPricingId);
    shiftCubit.loadData(serviceShiftsList);
    resourceGroup = await _resourceGroupRepo.getResourceGroupsByService(
        serviceId: serviceId);

    if (hourlyGlobalData.packageType == PackageType.FixedPackage) {
      checkSetFields(selectedPackage: selectedPackage);
      await getArriveShiftTime(
          serviceId: serviceId,
          shiftVisit:
              createFixedFirstStep!.selectedPackage!.visitShift.toString());
      await getCalenderOptions(
          visitShift:
              createFixedFirstStep!.selectedPackage!.visitShift.toString());
      loading.show;
      hoursNumListMain = await _hourlyContractRepo.getShiftHours(
        serviceId: createFixedFirstStep!.serviceId!,
        selectedPricingId: createFixedFirstStep!.packageId,
        shift: createFixedFirstStep!.selectedPackage!.visitShift.toString(),
      );
      loading.hide;
      await getServiceSetting(
          visitShift:
              createFixedFirstStep!.selectedPackage!.visitShift.toString());

      if (serviceSettings!.minimumNumberOfVisits != null &&
          serviceSettings!.maximumNumberOfVisits != null) {
        if ((serviceSettings!.minimumNumberOfVisits! *
                serviceSettings!.maximumNumberOfVisits!) >=
            (selectedPackage!.weeklyVisits! *
                selectedPackage.contractDuration!)) {
          visitNumListCubit.selectItems(Item(
              key: selectedPackage.weeklyVisits.toString(),
              value: selectedPackage.weeklyVisitName.toString()));

          durationNumListCubit.selectItems(Item(
              key: selectedPackage.contractDuration.toString(),
              value: selectedPackage.contractDurationName.toString()));
        }
      } else {
        visitNumListCubit.selectItems(Item(
            key: selectedPackage!.weeklyVisits.toString(),
            value: selectedPackage.weeklyVisitName.toString()));

        durationNumListCubit.selectItems(Item(
            key: selectedPackage.contractDuration.toString(),
            value: selectedPackage.contractDurationName.toString()));
      }
    }

    loading.hide;
  }

  checkEditableVisibleProperties(
      {EditableVisibleProperties? editableVisibleProperties}) {
    resourceGroupName = checkItem(
        name: "ResourceGroupId",
        editableVisibleProperties: editableVisibleProperties);
    employeeNumberName = checkItem(
        name: "EmployeeNumber",
        editableVisibleProperties: editableVisibleProperties);
    weeklyVisitName = checkItem(
        name: "WeeklyVisits",
        editableVisibleProperties: editableVisibleProperties);
    visitShiftName = checkItem(
        name: "VisitShift",
        editableVisibleProperties: editableVisibleProperties);
    contractDuration = checkItem(
        name: "ContractDuration",
        editableVisibleProperties: editableVisibleProperties);
    hoursNumberName = checkItem(
        name: "HoursNumber",
        editableVisibleProperties: editableVisibleProperties);
  }

  checkSetFields({SelectedPackageModel? selectedPackage}) {
    workerNumListCubit.selectItems(Item(
        key: selectedPackage!.employeeNumber.toString(),
        value: selectedPackage.employeeNumberName.toString()));

    // visitNumListCubit.selectItems(Item(
    //     key: selectedPackage.weeklyVisits.toString(),
    //     value: selectedPackage.weeklyVisitName.toString()));

    shiftCubit.selectItems(Item(
        key: selectedPackage.visitShift.toString(),
        value: selectedPackage.visitShiftName.toString()));

    hoursNumListCubit.selectItems(Item(
        key: selectedPackage.visitHours.toString(),
        value: selectedPackage.visitHours.toString()));

    // durationNumListCubit.selectItems(Item(
    //     key: selectedPackage.contractDuration.toString(),
    //     value: selectedPackage.contractDurationName.toString()));

    resourceGroupItemsCubit.selectItems(Item(
        key: selectedPackage.resourceGroupId.toString(),
        value: selectedPackage.resourceGroupName.toString()));
  }

  /// NUMBER OF WORKER DIALOG
  workerNumListDialog(
    String displayName,
  ) {}

  ///  Duration Dialog
  durationNumListDialog(
    String displayName,
  ) async {
    if (visitNumListCubit.state.selectedItems == null) {
      durationNumListCubit.loadData(durationNumListTemp);
    } else {
      if (hourlyGlobalData.packageType == PackageType.FixedPackage) {
        await validateFourNumOFVisits(validCheck: "visitNum");
      }
      durationNumListCubit.loadData(durationNumList);
    }

    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: durationNumListCubit,
      afterSelectItem: (Item item) {
        validateFourNumOFVisits(validCheck: "Duration");
      }, // context: context,
    );
  }

  ///VISITS NUMBER DIALOG
  visitNumListDialog(
    String displayName,
  ) async {
    if (durationNumListCubit.state.selectedItems == null) {
      visitNumListCubit.loadData(visitNumListTemp);
    } else {
      if (hourlyGlobalData.packageType == PackageType.FixedPackage) {
        await validateFourNumOFVisits(validCheck: "Duration");
      }
      visitNumListCubit.loadData(visitNumList);
    }
    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: visitNumListCubit,
      afterSelectItem: (Item item) {
        validateFourNumOFVisits(validCheck: "visitNum");
      },
    );
  }

  /// Num OF HOUR DIALOG
  hoursNumListDialog(
    String displayName,
  ) {
    hoursNumListCubit.loadData(hoursNumList);
    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: hoursNumListCubit,
      afterSelectItem: (Item item) {}, // context: context,
    );
  }

  periodDialog(
    String displayName,
  ) {
    shiftCubit.loadData(serviceShiftsList);
    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: shiftCubit,
      afterSelectItem: (Item item) async {
        loading.show;

        weeklyVisitName["edit"] = false;
        contractDuration["edit"] = false;
        hoursNumberName["edit"] = false;
        visitNumList = [];
        hoursNumListCubit.reset();
        visitNumListCubit.reset();
        durationNumListCubit.reset();

        if (availableDaysPost.visitStartTime != null) {
          availableDaysPost.visitStartTime = null;
          checkUserSelectTimeCubit.update(data: false);
        }

        showDurationAndNumOfVisitCubit.update(data: true);
        showNumOfHoursCubit.update(data: true);
        showNumOfVisitCubit.update(data: true);

        hoursNumListMain = await _hourlyContractRepo.getShiftHours(
          serviceId: createFixedFirstStep!.serviceId ?? '',
          selectedPricingId: createFixedFirstStep!.packageId,
          shift: shiftCubit.state.selectedItems!.key ??'',
        );

        loading.hide;
        await getArriveShiftTime(
            serviceId: createFixedFirstStep!.serviceId, shiftVisit: item.key!);
        await getCalenderOptions(visitShift: item.key!);
        await getServiceSetting(visitShift: item.key!);

        contractDuration["edit"] = true;
        weeklyVisitName["edit"] = true;
        showNumOfVisitCubit.update(data: true);
        showDurationAndNumOfVisitCubit.update(data: true);
      },
    );
  }

  ///VISITS NUMBER DIALOG
  resourceGroupListDialog(
    String displayName,
  ) {
    resourceGroupItemsCubit.loadData(resourceGroup);
    CustomAlertSelectItems.customSelectItems(
      displayName: displayName,
      selectItemsCubit: resourceGroupItemsCubit,
      afterSelectItem: (Item item) {},
    );
  }

  validateFourNumOFVisits({required String validCheck}) {
    if (validCheck == "visitNum") {
      durationNumList = [];
      if (serviceSettings!.minimumNumberOfVisits != null ||
          serviceSettings!.maximumNumberOfVisits != null) {
        int numOfVisitNumber =
            int.parse(visitNumListCubit.state.selectedItems!.key.toString());

        for (Item element in durationNumListTemp) {
          bool min =
              serviceSettings!.minimumNumberOfVisits != null ? true : false;
          bool max =
              serviceSettings!.maximumNumberOfVisits != null ? true : false;

          if (max && min) {
            if ((max &&
                    int.parse(element.key!) * numOfVisitNumber <=
                        serviceSettings!.maximumNumberOfVisits!) &&
                (min &&
                    int.parse(element.key!) * numOfVisitNumber >=
                        serviceSettings!.minimumNumberOfVisits!)) {
              durationNumList.add(element);
            }
          } else {
            if ((max &&
                    int.parse(element.key!) * numOfVisitNumber <=
                        serviceSettings!.maximumNumberOfVisits!) ||
                (min &&
                    int.parse(element.key!) * numOfVisitNumber >=
                        serviceSettings!.minimumNumberOfVisits!)) {
              durationNumList.add(element);
            }
          }
        }

        if (durationNumList.isEmpty) {
          showToast(
              msg: isArabic
                  ? "لا يوجد مدة تعاقد متاحه لعدد الزيارات قم باختيار عدد زيارات اقل"
                  : "There is no contract period available for the number of visits. Choose a lower number of visits",
              backgroundColor: AppColors.red);
        }
      } else {
        durationNumList = durationNumListTemp;
      }
    } else if (validCheck == "Duration") {
      visitNumList = [];
      if (serviceSettings!.minimumNumberOfVisits != null ||
          serviceSettings!.maximumNumberOfVisits != null) {
        int numOfDuration =
            int.parse(durationNumListCubit.state.selectedItems!.key.toString());

        for (Item element in visitNumListTemp) {
          bool min =
              serviceSettings!.minimumNumberOfVisits != null ? true : false;
          bool max =
              serviceSettings!.maximumNumberOfVisits != null ? true : false;

          if (max && min) {
            if ((max &&
                    int.parse(element.key!) * numOfDuration <=
                        serviceSettings!.maximumNumberOfVisits!) &&
                (min &&
                    int.parse(element.key!) * numOfDuration >=
                        serviceSettings!.minimumNumberOfVisits!)) {
              visitNumList.add(element);
            }
          } else {
            if ((max &&
                    int.parse(element.key!) * numOfDuration <=
                        serviceSettings!.maximumNumberOfVisits!) ||
                (min &&
                    int.parse(element.key!) * numOfDuration >=
                        serviceSettings!.minimumNumberOfVisits!)) {
              visitNumList.add(element);
            }
          }
        }

        if (visitNumList.isEmpty) {
          showToast(
              msg: isArabic
                  ? "لا يوجد عدد زيارات متاح لهذة الفترة قم باختيار مدة تعاقد اقل"
                  : "There is no number of visits available for this period. Choose a shorter contract period",
              backgroundColor: AppColors.red);
        }
      } else {
        visitNumList = visitNumListTemp;
      }
    }
  }

  getServiceSetting({required String visitShift}) async {
    serviceSettings = await _hourlyContractRepo.getServiceSettings(
        shift: visitShift);

    if (serviceSettings != null && serviceSettings!.serviceTimeType == 2) {
      /// DYNAMIC

      List<int> listOfHourNumber =
          hoursNumListMain!.map((e) => int.parse(e.key!)).toList();
      int minHourNumber = listOfHourNumber
          .reduce((current, next) => current < next ? current : next);

      var df = DateFormat("h:mm a");
      var st = df.parse(serviceSettings!.starttime);
      var et = df.parse(serviceSettings!.endtime);

      serviceSettings!.starttime = DateFormat('HH:mm').format(st);
      serviceSettings!.endtime = DateFormat('HH:mm').format(et);
      if (serviceSettings!.endtime == "00:00") {
        serviceSettings!.endtime = "24:00";
      }
      serviceSettings!.endTimeBeforeSubtract = serviceSettings!.endtime;

      /// USING calculateTimeDifference METHOD
      double val = double.parse(
              serviceSettings!.endtime.toString().replaceAll(":", ".")) -
          minHourNumber;
      serviceSettings!.endtime = val.toStringAsFixed(2);
      serviceSettings!.endtime =
          serviceSettings!.endtime.toString().replaceAll(".", ":");
      showInputDataTimeCubit.update(data: serviceSettings);
    } else {
      hoursNumList = hoursNumListMain;
      availableDaysPost.visitStartTime = serviceSettings!.starttime;
      showInputDataTimeCubit.update(data: null);
      if (hourlyGlobalData.packageType == PackageType.CreatePackage) {
        hoursNumberName["edit"] = true;
        showNumOfHoursCubit.update(data: true);
      }
    }
  }

  void numberOfHourFilter({required String sDuration}) {
    hoursNumList = [];
    double checkNumber = double.parse(sDuration.replaceAll(":", "."));

    for (Item element in hoursNumListMain!) {
      if (double.parse(element.key!) <= checkNumber) {
        hoursNumList!.add(element);
      }
    }

    if (hoursNumListCubit.state.selectedItems != null) {
      Item? isItemExists = hoursNumList!
          .where((element) =>
              element.key == hoursNumListCubit.state.selectedItems?.key)
          .firstOrNull;

      if (isItemExists == null) {
        hoursNumListCubit.reset();
      }
    }
  }

  Duration calculateTimeDifference(TimeOfDay time1, TimeOfDay time2) {
    final now = DateTime.now();
    final dateTime1 =
        DateTime(now.year, now.month, now.day, time1.hour, time1.minute);
    final dateTime2 =
        DateTime(now.year, now.month, now.day, time2.hour, time2.minute);

    final difference = dateTime1.difference(dateTime2);

    return difference;
  }

  getCalenderOptions({required String visitShift}) async {
    loading.show;
    showCalenderDaysCubit.update(data: false);
    selectDateCubit.reset();
    calenderOptions = await _hourlyContractRepo.getCalenderOptions(
        serviceId: createFixedFirstStep!.serviceId,
        visitShift: visitShift);
    if (calenderOptions != null) {
      showSelectDateCubit.update(data: true);
    }
    loading.hide;
  }

  getArriveShiftTime({String? serviceId, String? shiftVisit}) async {
    loading.show;
    String? arrivalTime = await _hourlyContractRepo.getShiftArrivalTime(
        serviceId: serviceId, shift: shiftVisit);
    loading.hide;
    if (arrivalTime != null && arrivalTime.replaceAll('"', '') != "null") {
      getArrivalTimeCubit.update(data: arrivalTime.replaceAll('"', ''));
    }
  }

  updateCalender(String s) {
    showCalenderDaysCubit.update(data: !showCalenderDaysCubit.state.data!);
  }

  /// SELECT DAY IN CALENDER
  onDateSelect(dateTime) {
    var formatter = DateFormat('dd/MM/y');
    String formatted = formatter.format(dateTime.value);
    selectDateCubit
        .selectItems(Item(key: dateTime.value.toString(), value: formatted));
    showCalenderDaysCubit.update(data: !showCalenderDaysCubit.state.data!);
  }

  disableMethod(String s) {}

  checkItem(
      {String? name, EditableVisibleProperties? editableVisibleProperties}) {
    Map<String, bool> map = {
      'show': false,
      'edit': false,
    };

    if (editableVisibleProperties != null) {
      map['show'] = editableVisibleProperties.visableProperties!.contains(name);
      map['edit'] =
          editableVisibleProperties.editableProperties!.contains(name);
    }
    return map;
  }

  getNextStep({dynamic args}) {
    BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
        .getStepDetailsByActionName(
            actionName:
                BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
                    .actionStep
                    .stepDetailsVm!
                    .nextStepAction,
            serviceType: ServiceType.hourlyServiceType,
            args: args);
  }

  getGetAvailableDays(
      {String? serviceId, String? pricingId, String? promotionCode}) async {
    List<SelectitemsCubit> selectItemsCubit = [
      selectDateCubit,
      workerNumListCubit,
      hoursNumListCubit,
      shiftCubit,
      visitNumListCubit,
      durationNumListCubit,
      resourceGroupItemsCubit
    ];

    if (!SelectItemValidator.validationfunction(
            selectitemsCubitList: selectItemsCubit) ||
        availableDaysPost.visitStartTime == null) {
      if (availableDaysPost.visitStartTime == null &&
          shiftCubit.state.selectedItems != null) {
        checkUserSelectTimeCubit.update(data: true);
      }
      return;
    }

    loading.show;
    if (hourlyGlobalData.packageType == PackageType.FixedPackage) {
      availableDaysPost.promotionCode = promotionCode;
    } else {
      /// في حالة صمم باقتك انا اكيد مش معايا promotion ببعتله ب null
      availableDaysPost.promotionCode = null;
    }
    availableDaysPost.selectedHourlyPricingId = pricingId;
    availableDaysPost.contractDuration =
        durationNumListCubit.state.selectedItems!.key;
    availableDaysPost.hoursCount = hoursNumListCubit.state.selectedItems!.key;
    availableDaysPost.empCount = workerNumListCubit.state.selectedItems!.key;
    availableDaysPost.weeklyVisits = visitNumListCubit.state.selectedItems!.key;
    availableDaysPost.visitShift = shiftCubit.state.selectedItems!.key;
    availableDaysPost.contractStartDate =
        selectDateCubit.state.selectedItems!.value;
    availableDaysPost.serviceId = serviceId;
    availableDaysPost.resourceGroupId =
        resourceGroupItemsCubit.state.selectedItems!.key;
    availableDaysPost.days =
        calenderOptions != null ? calenderOptions!.enableDays?.join(',') : null;

    List<AvailableDayWithDateModel>? availableDays =
        await _hourlyContractRepo.getAvailableDaysWithDate(
            requestModel: availableDaysPost,);
    loading.hide;
    if (availableDays != null) {
      /// if List is empty
      // جميع الزيارات محجوزة لهذا اليوم نعتذر منكم ونأمل تفضلكم باختيار يوم آخر أو جنسية أخرى
      if (availableDays.isEmpty) {
        await customAlertMessage(
            isBarrierDismissible: true,
            txt: GlobalWords.noAvilableDayeMessage.tr,
            alertType: GlobalWords.sorry.tr);

        /// if visits > days
        // عزيزي العميل , لا يوجد أيام مفضلة متاحة تكفي لتغطية عدد الزيارات الأسبوعية المطلوبة, من فضلك قم بتغيير عدد الزيارات الأسبوعية
      } else if (int.parse(visitNumListCubit.state.selectedItems!.key!) >
          availableDays.length) {
        await customAlertMessage(
            isBarrierDismissible: true,
            txt: HourlyTR.NotEnoughDay.tr,
            alertType: GlobalWords.sorry.tr);
      } else {
        /// check if the selected day is available in list
        List<bool> isSelectedDayAvailable = availableDays
            .map((e) => e.date == selectDateCubit.state.selectedItems!.value)
            .toList();
        if (isSelectedDayAvailable.contains(true)) {
          getNextStep(
              args: CreateFixedSecondStep(
            numOfVisit: int.parse(visitNumListCubit.state.selectedItems!.key!),
            days: availableDays,
            daySelected: selectDateCubit.state.selectedItems!.key,
            serviceId: serviceId,
            availableDaysPost: availableDaysPost,
          ));
        } else {
          /// if there days but not == selected calender day
          // اليوم الذي اخترته غير متاح ويوجد أيام متاحة اخري يمكنك التعاقد عليها,استكمال؟
          customAlertOptional(
              alertType: AlertType.alert.tr,
              title: GlobalWords.dayChoseNotAvailableThereOtherAvailableDays.tr,
              onTap: () {
                goBack();
                //TODO: getNextStep()
                getNextStep(
                    args: CreateFixedSecondStep(
                  numOfVisit:
                      int.parse(visitNumListCubit.state.selectedItems!.key!),
                  days: availableDays,
                  daySelected: selectDateCubit.state.selectedItems!.key,
                  serviceId: serviceId,
                  availableDaysPost: availableDaysPost,
                ));
              },
              onCancel: () {
                goBack();
              });
        }
      }
    }
  }
}

// serviceSettings.starttime = "08:25AM";
// serviceSettings.endtime = "4:05PM";

// DateTime date= DateFormat.jm().parse(serviceSettings.starttime);
// DateTime date2= DateFormat("hh:mma").parse(serviceSettings.endtime); //

// print(date);
// print(date2);
// serviceSettings.starttime =  time12to24Format(serviceSettings.starttime);
// serviceSettings.endtime =  time12to24Format(serviceSettings.endtime);
