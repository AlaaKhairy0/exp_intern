import 'dart:convert';
import 'package:exp_intern_app/features/services/hours_service/data/models/selected_package_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../../../core/components/alert/custom_alert_child.dart';
import '../../../../../../core/components/alert/custom_alert_message.dart';
import '../../../../../../core/components/alert/custom_alert_option.dart';
import '../../../../../../core/components/button/button.dart';
import '../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../core/cubits/loading_cubit/loading_cubit.dart';
import '../../../../../../core/di/injection.dart';
import '../../../../../../core/helper/calender_date_custom_day/calender_day_custom_day.dart';
import '../../../../../../core/helper/calender_date_custom_day/model/day_custom.dart';
import '../../../../../../core/routes/routes.dart';
import '../../../../../../core/utility/all_app_words.dart';
import '../../../../../../core/utility/app_setting.dart';
import '../../../../../../core/utility/app_theme.dart';
import '../../../../../../core/utility/enums.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../data/models/available_day_with_date_model.dart';
import '../../../data/models/contract_visits.dart';
import '../../../data/models/dynamic_hourly_reservation_model.dart';
import '../../../data/models/hourly_pricing_model.dart';
import '../../../data/models/select_package_hourly_post.dart';
import '../../../domain/repo/hourly_contract_repo.dart';
import '../../data/hourly_global_data.dart';
import 'components/hourly_visits_item.dart';
import 'components/preferred _contact_person.dart';
import 'fixed_package_second_screen.dart';

class FixedPackageSecondData {
  List<DayCustom> availableDay = [];
  List<DayCustom> selectedAvailableDay = [];
  Map<String, dynamic>? packageProperties;
  bool hintMessaged = false;
  bool allSelected = false;
  late bool availablePackage;
  CreateFixedSecondStep? createFixedSecondStep;
  final Loading loading = Loading();
  final TextEditingController promotionCode = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  GlobalKey<FormState> contactPersonKey = GlobalKey();
  final focusNodeForUnfocussing = FocusNode();
  DateFormat formatter = DateFormat('dd/MM/y');

  final HourlyContractRepo _hourlyContractRepo = instance<HourlyContractRepo>();

  GenericCubit<bool> hintMessageCubit = GenericCubit(data: true);
  GenericCubit<bool>? checkTermsCubit = GenericCubit(data: false);
  GenericCubit<bool>? checkPackageClick = GenericCubit(data: false);
  GenericCubit<bool> updateDiscountDescriptionCubit = GenericCubit(data: false);
  GenericCubit<String> promotionCodeCubit = GenericCubit(data: '');
  GenericCubit<PromotionStateModel> promotionCodeHintCubit = GenericCubit();
  GenericCubit<HourlyPricingModel?> getHourlyPricingPackageCubit = GenericCubit();
  GenericCubit<List<DayCustom>> getDayCustomCubit = GenericCubit();

  initData() async {
    createFixedSecondStep = Get.arguments;
    await getDays(
      numberOfVisitInWeek: createFixedSecondStep!.numOfVisit,
      days: createFixedSecondStep!.days!,
      daySelected: createFixedSecondStep!.daySelected,
      availableDaysPost: createFixedSecondStep!.availableDaysPost,
    );
  }

  getDays(
      {int? numberOfVisitInWeek,
      required List<AvailableDayWithDateModel> days,
      String? daySelected,
        DynamicHourlyReservationModel? availableDaysPost}) async {
    loading.show;
    // days = DaysManger.sortDays(days); // SORT LIST
    availableDay = DaysManger.getDaysCustomEnWithDate(
        days); // Check day is existing in list of days , If not show hint message
    for (var element in availableDay) {
      if (element.nameEN!.toLowerCase() ==
          DateFormat('EEEE')
              .format(DateTime.parse(daySelected!))
              .toLowerCase()) {
        selectedAvailableDay.add(element); // ELEMENT IN LIST OF DAYS TO SEND
        element.state = true; // DAY IS EXISTING
        hintMessageCubit.update(data: false); // DAY Selected Found
      }
    }
    await loadDays(availableDay: availableDay);
    loading.hide;
    if (allSelected) {
      getHourlyPricing(availableDaysPost: availableDaysPost!);
    }
  }

  loadDays({required List<DayCustom> availableDay}) {
    allSelected = false;
    if (availableDay
            .where((element) => element.state == true)
            .toList()
            .length ==
        createFixedSecondStep!.numOfVisit) {
      allSelected = true;
    }
    getDayCustomCubit.update(data: availableDay);
  }

  updateDayState({DayCustom? dayCustom}) {
    var dayList = getDayCustomCubit.state.data!;
    for (var element in dayList) {
      if (element.index == dayCustom!.index) {
        element.state = !element.state;
      }
    }
    loadDays(availableDay: dayList);
  }

  getHourlyPricing({required DynamicHourlyReservationModel availableDaysPost}) async {
    loading.show;

    if (hourlyGlobalData.packageType == PackageType.CreatePackage) {
      availableDaysPost.promotionCode = promotionCode.text == "NO-Promotion"
          ? "": promotionCode.text;
    }
    availableDaysPost.days = selectedAvailableDay
        .map((element) {
          return element.nameEN;
        })
        .toList().join(',');

    availableDaysPost.contractStartDate = formatter.format(selectedAvailableDay
        .reduce((currMin, date) =>
    date.date!.isBefore(currMin.date!) ? date : currMin).date!);

    HourlyPricingModel? hourlyPricingPackage = await getHourlyPackage(availableDaysPost: availableDaysPost);

    if ( hourlyPricingPackage != null){
      for (SelectedPackageModel packageItem in hourlyPricingPackage.hourlyPackages!) {

        /// CONDITION LIKE WEB APP
        if( packageItem.promotionState?.promotionStatus == 3 ||
            packageItem.promotionState?.promotionStatus == 4 ||
            packageItem.promotionState?.promotionStatus == 5 ||
            packageItem.promotionState?.promotionStatus == 6 ||
            packageItem.promotionState?.promotionStatus == 7 ){

          await customAlertOptional(
              alertType: AlertType.sorry.tr,
              title: packageItem.promotionState!.promotionName != null
                  ? packageItem.promotionState!.promotionName.toString()
                  : isArabic
                      ? "عزيزي العميل, التاريخ الذي اخترته لا يتناسب مع شروط الباقة الحالية وبالتالي لا يمكن تطبيق الخصم, سيتم البحث عن كود خصم آخر متاح متوافق مع التاريخ المختار ليتم تطبيقه"
                      : "Dear customer, the date you chose does not fit the terms of the current package and therefore the discount cannot be applied. Another available discount code compatible with the chosen date will be searched for it to be applied",
              willPopScope: false,
              widthTextButton:  isArabic ? 200.w : 250.w,
              textButton: isArabic ? "بحث بكود خصم جديد" : "Search new discount code",
              onTap: () async{
                goBack();
                availableDaysPost.promotionCode = ""; /// SELECT OTHER PROMOTION CUZ PROMOTION OF FIXED PACKAGE IS INVALID
                HourlyPricingModel? hourlyPricingPackage = await getHourlyPackage(availableDaysPost: availableDaysPost);
                updatePackageItems(hourlyPricingPackage: hourlyPricingPackage);
              },
              onCancel: () {
                goBack();
                updatePackageItems(hourlyPricingPackage: hourlyPricingPackage);
              });
          return ; /// FIRST ITEM IN LIST
        }else{
          updatePackageItems(hourlyPricingPackage: hourlyPricingPackage);
          return;
        }
      }
    }
  }

  Future<HourlyPricingModel?> getHourlyPackage({required DynamicHourlyReservationModel availableDaysPost})async{
    loading.show ;
    HourlyPricingModel? hourlyPricingPackage = await _hourlyContractRepo.getHourlyPricing(
      requestModel: availableDaysPost);
    loading.hide;
    return hourlyPricingPackage ;
  }

  updatePackageItems({ HourlyPricingModel? hourlyPricingPackage}){
    availablePackage = false;
    if (hourlyPricingPackage != null) {
      for (var e in hourlyPricingPackage.hourlyPackages!) {
        if (e.isAvailable!) {
          availablePackage = true;
        }
      }
      try {
        packageProperties = jsonDecode(hourlyPricingPackage.packageProperties!);
      } catch (_) {}
      /// AYMAN IMPLEMENT THIS CODE
      if (hourlyGlobalData.packageType == PackageType.CreatePackage &&
          hourlyPricingPackage.hourlyPackages[0].isAvailable!) {

        if (!hourlyPricingPackage.hourlyPackages[0].promotionCode
            .toString()
            .contains("NO-Promotion")) {
          promotionCode.text =
              hourlyPricingPackage.hourlyPackages[0].promotionCode ?? '';
          promotionCodeCubit.update(
              data: hourlyPricingPackage.hourlyPackages[0].promotionCode ??'');
          promotionCodeHintCubit.update(
              data: hourlyPricingPackage.hourlyPackages[0].promotionState!);
        } else {
          if (promotionCode.text.isEmpty) {
            promotionCode.text ='';
            promotionCodeHintCubit.update(data: PromotionStateModel());
          }else{
            promotionCode.text =
                hourlyPricingPackage.hourlyPackages[0].promotionCode??'';
            promotionCodeCubit.update(
                data: hourlyPricingPackage.hourlyPackages[0].promotionCode??'');
            promotionCodeHintCubit.update(
                data: hourlyPricingPackage.hourlyPackages[0].promotionState!);
          }
        }
      } else {
        promotionCodeHintCubit.update(data: PromotionStateModel());
      }
      getHourlyPricingPackageCubit.update(data: hourlyPricingPackage);
    }
  }

  getExpectedVisits() async {
    bool resultPackageClick = false;
    for (var e in getHourlyPricingPackageCubit.state.data!.hourlyPackages!) {
      if (e.state!) {
        resultPackageClick = true;
      }
    }
    if (availablePackage) {
      if (resultPackageClick) {
        loading.show;
        SelectPackageHourlyPost selectPackageHourlyPost =
            SelectPackageHourlyPost();

        getHourlyPricingPackageCubit.state.data!.hourlyPackages.forEach((e) {
          if (e.state!) {
            // selectPackageHourlyPost.extraVisits =
            //     e.promotionFreeVisitsCount.toString();
            selectPackageHourlyPost.visitShift = e.visitShift.toString();
          }
        });
        selectPackageHourlyPost.days =
            createFixedSecondStep!.availableDaysPost!.days;
        selectPackageHourlyPost.weeklyvisits =
            createFixedSecondStep!.availableDaysPost?.weeklyVisits;
        selectPackageHourlyPost.startDate =
            createFixedSecondStep!.availableDaysPost?.contractStartDate;
        selectPackageHourlyPost.contractDuration =
            createFixedSecondStep!.availableDaysPost?.contractDuration;

        selectPackageHourlyPost.visitStartTime =
            createFixedSecondStep!.availableDaysPost!.visitStartTime;

        List<Datum> visits = await _hourlyContractRepo.getExpectedVisits(
            selectPackageHourlyPost: selectPackageHourlyPost);

        loading.hide;
        if (visits.isNotEmpty) {
          await customAlertChild(
            context: Get.context!,
            child: HourlyVisitsItem(visits: visits),
            title: HourlyTR.showVisits.tr,
          );
        } else {
          await customAlertMessage(
            txt: HourlyTR.thereNoVisitsContract.tr,
            alertType: AlertType.sorry.tr,
          );
        }
      } else {
        checkPackageClick!.update(data: true);
      }
    }
  }

  cleanHourlyPricingState() async {
    loading.show;
    await Future.delayed(const Duration(milliseconds: 200));
    getHourlyPricingPackageCubit.update(data: null);
    loading.hide;
  }

  checkLength({int? length}) {
    if (length == 1) {
      if (getHourlyPricingPackageCubit
          .state.data!.hourlyPackages![0].isAvailable!) {
        getHourlyPricingPackageCubit.state.data!.hourlyPackages![0].state =
            true;
        checkPackageClick!.update(data: false);
      }
    }
  }

  checkTerms() {
    bool resultPackageClick = false;
    for (var e in getHourlyPricingPackageCubit.state.data!.hourlyPackages!) {
      if (e.state!) {
        resultPackageClick = true;
      }
    }
    if (availablePackage) {
      if (resultPackageClick) {
        if (checkTermsCubit!.state.data!) {
          nextStep(availableDaysPost: createFixedSecondStep!.availableDaysPost);
        } else {
          checkTermsCubit!.update(data: false);
        }
      } else {
        checkPackageClick!.update(data: true);
      }
    }
  }

  nextStep({DynamicHourlyReservationModel? availableDaysPost}) async {
    contactPersonValidator(availableDaysPost: availableDaysPost);
  }

  contactPersonValidator({DynamicHourlyReservationModel? availableDaysPost}) async {
    showDialog(
        context: Get.context!,
        builder: (context) {
          return SimpleDialog(
            contentPadding: EdgeInsets.all(16.sp),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.sp)),
            children: [
              PreferredContactPersonDialog(
                  contactPersonKey: contactPersonKey,
                  phoneController: phoneController),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 16.h,
                  ),
                  Expanded(
                      child: CustomButton(
                        text: HourlyTR.edit.tr,
                        height: 40.h,
                        fontSize: 16.sp,
                        color: AppColors.mainColor,
                        onPressed: () async{
                          if (contactPersonKey.currentState?.validate() == true) {
                            contactPersonKey.currentState!.save();
                            goBack();
                            loading.show;
                        var result =
                            await _hourlyContractRepo.contactPerson(
                                contactNumber: phoneController.text);
                        loading.hide;
                            if(result != null) {
                              createContract(availableDaysPost: availableDaysPost);
                            }
                          }
                        },
                      )),
                  SizedBox(
                    width: 16.h,
                  ),
                  Expanded(
                      child: CustomButton(
                        text: HourlyTR.notNow.tr,
                        color: AppColors.mainColor,
                        height: 40.h,
                        fontSize: 16.sp,
                        onPressed: () {
                          createContract(availableDaysPost: availableDaysPost);
                          goBack();
                        },
                      )),
                  SizedBox(
                    width: 16.w,
                  ),
                ],
              ),
              SizedBox(
                height: 18.h,
              ),
            ],
          );
        });
  }

  createContract({DynamicHourlyReservationModel? availableDaysPost}) async {
    loading.show;
    SelectPackageHourlyPost selectPackageHourlyPost = SelectPackageHourlyPost();
    for (var e in getHourlyPricingPackageCubit.state.data!.hourlyPackages) {
      if (e.state!) {
        selectPackageHourlyPost.hourlyPricingId = e.selectedHourlyPricingId;
        // selectPackageHourlyPost.extraVisits =
        //     e.promotionFreeVisitsCount.toString();
        selectPackageHourlyPost.visitShift = e.visitShift.toString();
        // selectPackageHourlyPost.promotionCode = e.promotionState!.promotionName;
        selectPackageHourlyPost.promotionCode = e.promotionCode.toString();
      }
    }

    selectPackageHourlyPost.resourceGroupId =
        availableDaysPost!.resourceGroupId;
    selectPackageHourlyPost.serviceId = availableDaysPost.serviceId;
    selectPackageHourlyPost.days = availableDaysPost.days;
    selectPackageHourlyPost.startDate = availableDaysPost.contractStartDate;
    selectPackageHourlyPost.contractDuration =
        availableDaysPost.contractDuration;
    selectPackageHourlyPost.hoursCount = availableDaysPost.hoursCount;
    selectPackageHourlyPost.empcount = availableDaysPost.empCount;
    selectPackageHourlyPost.weeklyvisits = availableDaysPost.weeklyVisits;
    selectPackageHourlyPost.isQuestionerDone = true;
    selectPackageHourlyPost.visitStartTime =
        createFixedSecondStep!.availableDaysPost!.visitStartTime;

    if (phoneController.text.isNotEmpty) {
      selectPackageHourlyPost.contactPerson = phoneController.text;
    }
    await BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
        .selectPackagePricingHourly(
            selectPackageHourlyPost: selectPackageHourlyPost);

    loading.hide;
  }
}
