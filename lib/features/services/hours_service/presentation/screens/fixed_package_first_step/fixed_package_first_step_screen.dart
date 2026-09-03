import 'package:exp_intern_app/features/services/hours_service/data/models/selected_package_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/components/Text/custom_text.dart';
import '../../../../../../core/components/button/button.dart';
import '../../../../../../core/components/calender_custom/range_picker_custom.dart';
import '../../../../../../core/components/custom_app_bar/custom_app_bar.dart';
import '../../../../../../core/components/custom_select_item_list.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../../../core/cubits/selectitems_cubit/selectitems_cubit.dart';
import '../../../../../../core/helper/calender_date_custom_day/calender_day_custom_day.dart';
import '../../../../../../core/helper/covert_string_to_date_time.dart';
import '../../../../../../core/models/editable_visible_properties.dart';
import '../../../../../../core/utility/all_app_words.dart';
import '../../../../../../core/utility/app_setting.dart';
import '../../../../../../core/utility/app_theme.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../data/models/service_setting.dart';
import '../../data/hourly_global_data.dart';
import 'custom_time_picker/widgets/bottom_picker.dart';
import 'fixed_package_first_step_data.dart';

class CreateFixedFirstStep extends StatefulWidget {
  final String? serviceId;
  final String? packageId;
  final String? promotionCode;

  final SelectedPackageModel? selectedPackage;

  final EditableVisibleProperties? editableVisibleProperties;

  const CreateFixedFirstStep(
      {super.key,
      this.serviceId,
      this.packageId,
      this.promotionCode,
      this.editableVisibleProperties,
      this.selectedPackage});

  @override
  State<CreateFixedFirstStep> createState() => _CreateFixedFirstStepState();
}

class _CreateFixedFirstStepState extends State<CreateFixedFirstStep> {
  FixedPackageFirstStepData fixedPackageFirstStepData = FixedPackageFirstStepData();

  @override
  void initState() {
    fixedPackageFirstStepData.initData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: CustomAppBar(
            textAppBar: HourlyTR.design.tr,
            onBackPressed: () {
              if (!hourlyGlobalData.hourlyOffer) {
                hourlyGlobalData.createFixedFirstStep = null;
              }
              BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).backPrev();
            },
          ),
          body: WillPopScope(
            onWillPop: () async {
              if (!hourlyGlobalData.hourlyOffer) {
                hourlyGlobalData.createFixedFirstStep = null;
              }
              BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).backPrev();
              return false;
            },
            child: ListView(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h, bottom: 16.h),
                  child: Column(
                    children: [
                      /// resource Group
                      fixedPackageFirstStepData.resourceGroupName['show']!
                          ? SelectItemList(
                        name: HourlyTR.nationality.tr,
                        selectItemsCubitTemp: fixedPackageFirstStepData.resourceGroupItemsCubit,
                        onTap: fixedPackageFirstStepData.resourceGroupName['edit']!
                            ? fixedPackageFirstStepData.resourceGroupListDialog
                            : fixedPackageFirstStepData.disableMethod,
                        enable: fixedPackageFirstStepData.resourceGroupName['edit'],
                      )
                          : const SizedBox(),

                      fixedPackageFirstStepData.resourceGroupName['show']! ? SizedBox(height: 16.h) : const SizedBox(),

                      /// Number Of Worker
                      fixedPackageFirstStepData.employeeNumberName['show']!
                          ? Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: fixedPackageFirstStepData.employeeNumberName['edit'] == true
                                  ? AppColors.fillColorBackGround
                                  : AppColors.fillColorBackGround,
                              border: Border.all(width: 1, color: AppColors.fillColorBorder),
                              borderRadius: BorderRadius.circular(16.sp),
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(top: 10.h, bottom: 10.h, left: 10.w, right: 10.w),
                              child: BlocBuilder<SelectitemsCubit, SelectitemsState>(
                                bloc: fixedPackageFirstStepData.workerNumListCubit,
                                builder: (context, state) {
                                  return Row(
                                    children: [
                                      SizedBox(
                                        width: 12.w,
                                      ),
                                      Text(
                                        HourlyTR.workernumber.tr,
                                        style: TextStyle(
                                            fontFamily: AppFonts.fontRegular,
                                            color: AppColors.black.withOpacity(.7),
                                            fontSize: 16.sp),
                                        textAlign: isArabic ? TextAlign.right : TextAlign.left,
                                      ),
                                      const Spacer(),
                                      Material(
                                        shape: const CircleBorder(),
                                        color: Colors.transparent,
                                        elevation: 0,
                                        child: InkWell(
                                          onTap: fixedPackageFirstStepData.employeeNumberName['edit']!
                                              ? () {
                                            for (var element in fixedPackageFirstStepData
                                                .workerNumListCubit.state.items!) {
                                              int currentSelected = fixedPackageFirstStepData
                                                  .workerNumListCubit.state.selectedItems?.key !=
                                                  null
                                                  ? int.parse(fixedPackageFirstStepData
                                                  .workerNumListCubit.state.selectedItems!.key!)
                                                  : 0;
                                              if (currentSelected == 0 ||
                                                  currentSelected < int.parse(element.key ?? '0')) {
                                                fixedPackageFirstStepData.workerNumListCubit
                                                    .selectItems(element);
                                                return;
                                              }
                                            }
                                          }
                                              : fixedPackageFirstStepData.disableMethod(HourlyTR.workernumber.tr),
                                          child: Container(
                                            padding: EdgeInsets.all(1.sp),
                                            decoration: BoxDecoration(
                                              border: Border.all(width: 1, color: AppColors.mainColor),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(Icons.add, size: 24.sp, color: AppColors.mainColor),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                                        child: Text(
                                          state.selectedItems != null && state.selectedItems!.value != null
                                              ? state.selectedItems!.key!
                                              : '0',
                                          style: TextStyle(
                                              height: 1.8,
                                              fontFamily: AppFonts.fontRegular,
                                              color: AppColors.black.withOpacity(.7),
                                              fontSize: 20.sp),
                                          textAlign: isArabic ? TextAlign.right : TextAlign.left,
                                        ),
                                      ),
                                      Material(
                                        shape: const CircleBorder(),
                                        color: Colors.transparent,
                                        elevation: 0,
                                        child: InkWell(
                                          onTap: fixedPackageFirstStepData.employeeNumberName['edit']!
                                              ? () {
                                            for (Item element in fixedPackageFirstStepData
                                                .workerNumListCubit.state.items!.reversed) {
                                              if (int.parse(fixedPackageFirstStepData
                                                  .workerNumListCubit.state.selectedItems!.key ??
                                                  '0') >
                                                  int.parse(element.key ?? '0')) {
                                                fixedPackageFirstStepData.workerNumListCubit
                                                    .selectItems(element);
                                                return;
                                              }
                                            }
                                          }
                                              : fixedPackageFirstStepData.disableMethod(HourlyTR.workernumber.tr),
                                          child: Container(
                                            padding: EdgeInsets.all(1.sp),
                                            decoration: BoxDecoration(
                                              border: Border.all(width: 1, color: AppColors.mainColor),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(Icons.remove, size: 24.sp, color: AppColors.mainColor),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 6.w,
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                          BlocBuilder<SelectitemsCubit, SelectitemsState>(
                            bloc: fixedPackageFirstStepData.workerNumListCubit,
                            buildWhen: (previous, current) {
                              if ((previous is SelectItemsError && current is SelectItemsLoad) ||
                                  current is SelectItemsSearch) {
                                return true;
                              } else if (current is SelectItemsError) {
                                return true;
                              } else {
                                return false;
                              }
                            },
                            builder: (context, state) {
                              if (state is SelectItemsError || state is SelectItemsLoad) {
                                return Align(
                                  alignment: isArabic ? Alignment.center : Alignment.center,
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.only(top: 6.h),
                                    child: CustomText(
                                      text: state.errorText.toString(),
                                      fontSize: 12.sp,
                                      // fontFamily: AppFonts.fontRegular,
                                      color: AppColors.red,
                                    ),
                                  ),
                                );
                              } else {
                                return const SizedBox();
                              }
                            },
                          ),
                        ],
                      )
                          : const SizedBox(),
                      fixedPackageFirstStepData.employeeNumberName['show']! ? SizedBox(height: 16.h) : const SizedBox(),

                      /// SHIFT AND CONTRACT DURATION
                      Row(
                        children: [
                          fixedPackageFirstStepData.visitShiftName['show']!
                              ? Expanded(
                            child: SelectItemList(
                              name: HourlyTR.shift.tr,
                              selectItemsCubitTemp: fixedPackageFirstStepData.shiftCubit,
                              onTap: fixedPackageFirstStepData.visitShiftName['edit']!
                                  ? fixedPackageFirstStepData.periodDialog
                                  : fixedPackageFirstStepData.disableMethod,
                              enable: fixedPackageFirstStepData.visitShiftName['edit']!,
                            ),
                          )
                              : Container(),
                          fixedPackageFirstStepData.visitShiftName['show']! &&
                              fixedPackageFirstStepData.contractDuration['show']!
                              ? SizedBox(
                            width: 12.w,
                          )
                              : Container(),
                          BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
                            bloc: fixedPackageFirstStepData.showDurationAndNumOfVisitCubit,
                            builder: (context, state) {
                              return fixedPackageFirstStepData.contractDuration['show']!
                                  ? Expanded(
                                child: SelectItemList(
                                  name: HourlyTR.contractduration.tr,
                                  selectItemsCubitTemp: fixedPackageFirstStepData.durationNumListCubit,
                                  onTap: fixedPackageFirstStepData.contractDuration['edit']!
                                      ? fixedPackageFirstStepData.durationNumListDialog
                                      : fixedPackageFirstStepData.disableMethod,
                                  enable: fixedPackageFirstStepData.contractDuration['edit'],
                                ),
                              )
                                  : Container();
                            },
                          ),
                        ],
                      ),
                      if (fixedPackageFirstStepData.visitShiftName['show']! ||
                          fixedPackageFirstStepData.contractDuration['show']!)
                        SizedBox(height: 16.h),

                      /// SELECT TIME
                      BlocBuilder<GenericCubit<ServiceSettings?>, GenericState<ServiceSettings?>>(
                        bloc: fixedPackageFirstStepData.showInputDataTimeCubit,
                        builder: (context, state) {
                          if (state is GenericUpdate) {
                            return state.data != null
                                ? InkWell(
                                onTap: () async {
                                  String st = state.data!.starttime!.toString();
                                  String et = state.data!.endtime!.toString();

                                  List<int> stListHourMin = st.split(":").map(int.parse).toList();
                                  List<int> etListHourMin = et.split(":").map(int.parse).toList();

                                  DateTime currentTime = DateTime.now();
                                  DateTime minCurrentTime = currentTime.copyWith(
                                    hour: stListHourMin.first,
                                    minute: stListHourMin.length == 1 ? 00 : stListHourMin.last,
                                  );
                                  DateTime maxCurrentTime = currentTime.copyWith(
                                      hour: etListHourMin.first,
                                      minute: etListHourMin.length == 1 ? 00 : etListHourMin.last);

                                  BottomPicker.time(
                                      initialDateTime: minCurrentTime,
                                      minDateTime: minCurrentTime,
                                      maxDateTime: maxCurrentTime,
                                      isDismissible: true,
                                      description: isArabic
                                          ? "الفترة المتاحه تبدأ من $st الي $et "
                                          : "The available period starts from $st to $et",
                                      onSubmit: (dateTime) {
                                        String formattedTime = DateFormat.jm().format(dateTime);
                                        state.data!.userSelectedTime = formattedTime;

                                        fixedPackageFirstStepData.checkUserSelectTimeCubit.update(data: false);
                                        fixedPackageFirstStepData.availableDaysPost.visitStartTime =
                                            formattedTime;
                                        fixedPackageFirstStepData.showInputDataTimeCubit
                                            .update(data: state.data!);

                                        String userInput = DateFormat.Hm().format(dateTime);
                                        List<int> userInputList = userInput.split(":").map(int.parse).toList();
                                        String etBeforeSubtract = state.data!.endTimeBeforeSubtract!.toString();
                                        List<int> etListBeforeSubtract =
                                        etBeforeSubtract.split(":").map(int.parse).toList();

                                        TimeOfDay time1 = TimeOfDay(
                                            hour: etListBeforeSubtract.first,
                                            minute: etListBeforeSubtract.length == 1
                                                ? 00
                                                : etListBeforeSubtract.last);
                                        TimeOfDay time2 = TimeOfDay(
                                            hour: userInputList.first,
                                            minute: userInputList.length == 1 ? 00 : userInputList.last);

                                        Duration duration =
                                        fixedPackageFirstStepData.calculateTimeDifference(time1, time2);
                                        String sDuration =
                                            "${duration.inHours}:${duration.inMinutes.remainder(60)}";

                                        fixedPackageFirstStepData.numberOfHourFilter(sDuration: sDuration);
                                        fixedPackageFirstStepData.hoursNumberName["edit"] = true;
                                        fixedPackageFirstStepData.showNumOfHoursCubit.update(data: true);
                                      },
                                      use24hFormat: false)
                                      .show(context);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 10.w),
                                  margin: EdgeInsets.only(bottom: 15.h),
                                  decoration: BoxDecoration(
                                      color: AppColors.fillColorBackGround,
                                      borderRadius: BorderRadius.circular(16.sp),
                                      border: Border.all(width: 1, color: AppColors.fillColorBorder)),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        AppImage.clock_icon,
                                        height: 30.h,
                                      ),
                                      SizedBox(
                                        width: 10.w,
                                      ),
                                      Expanded(
                                        child: CustomText(
                                          text: state.data!.userSelectedTime == null
                                              ? isArabic
                                              ? "من فضلك اضغط هنا لتحديد الوقت المطلوب لبدا الزيارة"
                                              : "Please click here to specify the desired start time for the visit"
                                              : isArabic
                                              ? "تم تحديد الوقت لبدا الزيارة"
                                              : "The time was set for the visit to begin",
                                          color: state.data!.userSelectedTime == null
                                              ? AppColors.red
                                              : AppColors.mainColor,
                                          fontSize: 14.sp,
                                          fontFamily: AppFonts.fontRegular,
                                        ),
                                      ),

                                      SizedBox(
                                        width: 10.w,
                                      ),

                                      CustomText(
                                        text: state.data!.userSelectedTime == null
                                            ? isArabic
                                            ? "لم يحدد"
                                            : "Time not specified"
                                            : state.data!.userSelectedTime.toString(),
                                        color: state.data!.userSelectedTime == null
                                            ? AppColors.black
                                            : AppColors.mainColor,
                                        fontSize: 14.sp,
                                        fontFamily: AppFonts.fontRegular,
                                        // bold: state.data!.userSelectedTime == null ? false : true,
                                      ),
                                      // Text(state.data!.userSelectedTime.toString())
                                    ],
                                  ),
                                ))
                                : Container();
                          } else {
                            return Container();
                          }
                        },
                      ),

                      /// SELECT TIME VALIDATION
                      BlocBuilder<GenericCubit<bool?>, GenericState<bool?>>(
                        bloc: fixedPackageFirstStepData.checkUserSelectTimeCubit,
                        builder: (context, state) {
                          if (state is GenericUpdate) {
                            return state.data!
                                ? Container(
                              margin: EdgeInsets.only(bottom: 10.h),
                              child: CustomText(
                                text: isArabic
                                    ? "برجاء اختيار وقت بدا الزيارة"
                                    : "Please select a start time for your visit",
                                color: AppColors.red,
                                fontSize: 12.sp,
                                fontFamily: AppFonts.fontRegular,
                              ),
                            )
                                : Container();
                          } else {
                            return Container();
                          }
                        },
                      ),

                      /// VISIT NUMBER AMD HOUR NUMBER
                      Row(
                        children: [
                          BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
                            bloc: fixedPackageFirstStepData.showNumOfVisitCubit,
                            builder: (context, state) {
                              return fixedPackageFirstStepData.weeklyVisitName['show']!
                                  ? Expanded(
                                child: SelectItemList(
                                  name: HourlyTR.visitnumber.tr,
                                  selectItemsCubitTemp: fixedPackageFirstStepData.visitNumListCubit,
                                  onTap: fixedPackageFirstStepData.weeklyVisitName['edit']!
                                      ? fixedPackageFirstStepData.visitNumListDialog
                                      : fixedPackageFirstStepData.disableMethod,
                                  enable: fixedPackageFirstStepData.weeklyVisitName['edit'],
                                ),
                              )
                                  : Container();
                            },
                          ),
                          fixedPackageFirstStepData.weeklyVisitName['show']! &&
                              fixedPackageFirstStepData.hoursNumberName['show']!
                              ? SizedBox(
                            width: 12.w,
                          )
                              : Container(),
                          BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
                            bloc: fixedPackageFirstStepData.showNumOfHoursCubit,
                            builder: (context, state) {
                              return fixedPackageFirstStepData.hoursNumberName['show']!
                                  ? Expanded(
                                child: SelectItemList(
                                  name: HourlyTR.hourenumber.tr,
                                  selectItemsCubitTemp: fixedPackageFirstStepData.hoursNumListCubit,
                                  onTap: fixedPackageFirstStepData.hoursNumberName['edit']!
                                      ? fixedPackageFirstStepData.hoursNumListDialog
                                      : fixedPackageFirstStepData.disableMethod,
                                  enable: fixedPackageFirstStepData.hoursNumberName['edit'],
                                ),
                              )
                                  : Container();
                            },
                          ),
                        ],
                      ),
                      if (fixedPackageFirstStepData.hoursNumberName['show']! ||
                          fixedPackageFirstStepData.weeklyVisitName['show']!)
                        SizedBox(height: 16.h),

                      /// ARRIVE TIME SHIFT
                      BlocBuilder<GenericCubit<String>, GenericState<String>>(
                        bloc: fixedPackageFirstStepData.getArrivalTimeCubit,
                        builder: (context, state) {
                          if (state is GenericUpdate) {
                            return Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(12.sp),
                                  decoration: BoxDecoration(
                                    color: AppColors.fillColorBackGround,
                                    borderRadius: BorderRadius.circular(16.sp),
                                    border: Border.all(
                                      width: 1,
                                      color: AppColors.fillColorBorder,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          SvgPicture.asset(
                                            AppImage.item,
                                            width: 16.w,
                                            height: 16.h,
                                            color: AppColors.mainColor,
                                          ),
                                          SizedBox(
                                            width: 8.w,
                                          ),
                                          Expanded(
                                            child: CustomText(
                                                text: state.data.toString(),
                                                color: AppColors.black,
                                                fontSize: 16.sp,
                                                fontFamily: AppFonts.fontRegular),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 8.h,
                                      ),
                                      CustomText(
                                          text: AppWords.hint.tr,
                                          color: AppColors.red,
                                          fontSize: 16.sp,
                                          fontFamily: AppFonts.fontRegular),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 16.h),
                              ],
                            );
                          } else {
                            return Container();
                          }
                        },
                      ),

                      /// First Date visit of visit
                      BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
                        bloc: fixedPackageFirstStepData.showSelectDateCubit,
                        builder: (context, state) {
                          return Visibility(
                            visible: state.data!,
                            child: SelectItemList(
                                name: HourlyTR.firstvisitdate.tr,
                                selectItemsCubitTemp: fixedPackageFirstStepData.selectDateCubit,
                                onTap: fixedPackageFirstStepData.updateCalender),
                          );
                        },
                      ),
                      SizedBox(height: 16.h),

                      /// SHOW AND HIDE CALENDER
                      BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
                        bloc: fixedPackageFirstStepData.showCalenderDaysCubit,
                        builder: (context, state) {
                          if (state is GenericUpdate) {
                            return fixedPackageFirstStepData.showCalenderDaysCubit.state.data!
                                ? Column(
                              children: [
                                RangePickerCustom(
                                  day: DaysManger.getDaysCustomEn(
                                      fixedPackageFirstStepData.calenderOptions!.enableDays ?? []),
                                  minDate: covertStringToDateTime(
                                      dataTime: fixedPackageFirstStepData.calenderOptions!.minDate!),
                                  maxDate: covertStringToDateTime(
                                      dataTime: fixedPackageFirstStepData.calenderOptions!.maxDate!),
                                  disableDays: fixedPackageFirstStepData.calenderOptions!.disableDates!
                                      .map((date) => covertStringToDateTime(dataTime: date))
                                      .toList(),
                                  onDateSelect: fixedPackageFirstStepData.onDateSelect,
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                              ],
                            )
                                : Container();
                          } else {
                            return Container();
                          }
                        },
                      ),

                      /// PREV AND NEXT BUTTON
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        child: Row(
                          children: [
                            CustomButton(
                              width: 128.w,
                              color: AppColors.secondaryColor,
                              colorFont: AppColors.black,
                              text: GlobalWords.prev.tr,
                              onPressed: () {
                                BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).backPrev();
                              },
                            ),
                            const Spacer(),
                            CustomButton(
                              width: 128.w,
                              addArrow: true,
                              onPressed: () {
                                fixedPackageFirstStepData.getGetAvailableDays(
                                    serviceId: fixedPackageFirstStepData.createFixedFirstStep!.serviceId,
                                    promotionCode: fixedPackageFirstStepData.createFixedFirstStep!.promotionCode,
                                    pricingId: fixedPackageFirstStepData.createFixedFirstStep!.packageId);
                              },
                              text: GlobalWords.next.tr,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 40.h,
                      )
                    ],
                  ),
                )
              ],
            ),
          ),

        ),
        Loader(
          loading: fixedPackageFirstStepData.loading,
        ),
        Loader(loading: BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).loading),
      ],
    );
  }
}
