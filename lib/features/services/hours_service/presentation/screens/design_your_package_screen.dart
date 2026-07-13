import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/utils/routes_manager.dart';
import 'package:exp_intern_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/base/request_status_enum.dart';
import '../../../../../core/widgets/custom_drop_down_field.dart';
import '../../../../dynamic_steps/data/models/dynamic_step_model.dart';
import '../../../../resource_group/presentation/cubit/resource_group_cubit.dart';
import '../../../../resource_group/presentation/cubit/resource_group_state.dart';
import '../../data/models/dynamic_hourly_reservation_model.dart';
import '../../data/models/time_slot_model.dart';
import '../cubit/hourly_contract_cubit.dart';
import '../cubit/hourly_contract_states.dart';
import '../widgets/custom_date_picker_field.dart';
import '../../../../../generated/locale_keys.g.dart';

class DesignYourPackageScreen extends StatefulWidget {
  final String serviceId;
  final DynamicStepModel currentStepData;

  const DesignYourPackageScreen({
    super.key,
    required this.serviceId,
    required this.currentStepData,
  });

  @override
  State<DesignYourPackageScreen> createState() =>
      _DesignYourPackageScreenState();
}

class _DesignYourPackageScreenState extends State<DesignYourPackageScreen> {
  int? selectedWorkersCount;
  String? selectedNationality;
  int? selectedShift;
  int? selectedDuration;
  int? selectedVisit;
  int? selectedShiftHour;

  TimeSlotModel? selectedTimeSlotModel;
  String? firstVisitDate;

  @override
  void initState() {
    super.initState();
    context.read<ResourceGroupCubit>().getResourceGroupsByService(
      serviceId: widget.serviceId,
    );
    context.read<HourlyContractCubit>().getNumberOfWorkers(
      serviceId: widget.serviceId,
    );
    context.read<HourlyContractCubit>().getShifts(serviceId: widget.serviceId);
    context.read<HourlyContractCubit>().getContractDuration(
      serviceId: widget.serviceId,
    );
    context.read<HourlyContractCubit>().getNumberOfVisits(
      serviceId: widget.serviceId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocaleKeys.hourly_service_designYourPackageTitle.tr(),
          style: context.textTheme.titleLarge,
        ),
      ),
      body: BlocConsumer<HourlyContractCubit, HourlyContractState>(
        listener: (context, hourlyState) {
          if (hourlyState.availableDaysWithDateStatus ==
              RequestStatus.success) {
            final requestBody = DynamicHourlyReservationModel(
              serviceId: widget.serviceId,
              resourceGroupId: selectedNationality,
              empCount: selectedWorkersCount,
              contractDuration: selectedDuration,
              visitShift: selectedShift,
              hoursCount: selectedShiftHour,
              timeSlotId: selectedTimeSlotModel?.key,
              weeklyVisits: selectedVisit,
              contractStartDate: firstVisitDate,
              days: selectedTimeSlotModel?.enableDays?.join(','),
            );

            Navigator.pushNamed(
              context,
              RoutesManager.hourlyPackagePromotion,
              arguments: {
                'serviceId': widget.serviceId,
                'stepId': widget.currentStepData.stepId,
                'requestModel': requestBody,
                'cubit': context.read<HourlyContractCubit>(),
              },
            );
          } else if (hourlyState.availableDaysWithDateStatus ==
              RequestStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(hourlyState.errorMessage ?? 'Error')),
            );
          }
        },
        builder: (context, hourlyState) {
          final isLoading =
              hourlyState.availableDaysWithDateStatus == RequestStatus.loading;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              spacing: context.heightPct(.02),
              children: [
                BlocBuilder<ResourceGroupCubit, ResourceGroupState>(
                  builder: (context, resourceState) {
                    return CustomDropdownField<String>(
                      label: LocaleKeys.hourly_service_nationalityLabel.tr(),
                      value: selectedNationality,
                      hint: LocaleKeys.hourly_service_nationalityHint.tr(),
                      items: resourceState.resourceGroupsByService.map((e) {
                        return DropdownMenuItem<String>(
                          value: e.key,
                          child: Text(e.value ?? ''),
                        );
                      }).toList(),
                      onChanged: (val) =>
                          setState(() => selectedNationality = val),
                    );
                  },
                ),

                CustomDropdownField<int>(
                  label: LocaleKeys.hourly_service_workersCountLabel.tr(),
                  value: selectedWorkersCount,
                  hint: LocaleKeys.hourly_service_workersCountHint.tr(),
                  items: hourlyState.numOfWorkersList.map((e) {
                    return DropdownMenuItem<int>(
                      value: e.key != null
                          ? int.tryParse(e.key.toString())
                          : null,
                      child: Text(e.value ?? ''),
                    );
                  }).toList(),
                  onChanged: (val) =>
                      setState(() => selectedWorkersCount = val),
                ),

                CustomDropdownField<int>(
                  label: LocaleKeys.hourly_service_contractDurationLabel.tr(),
                  value: selectedDuration,
                  hint: LocaleKeys.hourly_service_contractDurationHint.tr(),
                  items: hourlyState.contractDurationList.map((e) {
                    return DropdownMenuItem<int>(
                      value: e.key != null
                          ? int.tryParse(e.key.toString())
                          : null,
                      child: Text(e.value ?? ''),
                    );
                  }).toList(),
                  onChanged: (val) => setState(() => selectedDuration = val),
                ),

                CustomDropdownField<int>(
                  label: LocaleKeys.hourly_service_shiftsLabel.tr(),
                  value: selectedShift,
                  hint: LocaleKeys.hourly_service_shiftsHint.tr(),
                  items: hourlyState.shiftsList.map((e) {
                    return DropdownMenuItem<int>(
                      value: e.key != null
                          ? int.tryParse(e.key.toString())
                          : null,
                      child: Text(e.value ?? ''),
                    );
                  }).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedShift = val;
                      selectedShiftHour = null;
                      selectedTimeSlotModel = null;
                      firstVisitDate = null;
                    });
                    if (val != null) {
                      context.read<HourlyContractCubit>().getShiftHours(
                        serviceId: widget.serviceId,
                        shift: val,
                      );
                    }
                  },
                ),

                CustomDropdownField<int>(
                  label: LocaleKeys.hourly_service_visitDurationLabel.tr(),
                  value: selectedShiftHour,
                  hint: selectedShift == null
                      ? LocaleKeys.hourly_service_visitDurationHintFirst.tr()
                      : LocaleKeys.hourly_service_visitDurationHint.tr(),
                  items: selectedShift == null
                      ? []
                      : hourlyState.shiftHoursList.map((e) {
                          return DropdownMenuItem<int>(
                            value: e.key != null
                                ? int.tryParse(e.key.toString())
                                : null,
                            child: Text(e.value ?? ''),
                          );
                        }).toList(),
                  onChanged: selectedShift == null
                      ? null
                      : (val) {
                          setState(() {
                            selectedShiftHour = val;
                            selectedTimeSlotModel = null;
                            firstVisitDate = null;
                          });
                          if (val != null && selectedShift != null) {
                            context.read<HourlyContractCubit>().getTimeSlots(
                              serviceId: widget.serviceId,
                              stepId: widget.currentStepData.stepId ?? '',
                              shift: selectedShift!,
                              hours: val,
                            );
                          }
                        },
                ),

                CustomDropdownField<TimeSlotModel>(
                  label: LocaleKeys.hourly_service_visitTimeLabel.tr(),
                  value: selectedTimeSlotModel,
                  hint: selectedShiftHour == null
                      ? LocaleKeys.hourly_service_visitTimeHintFirst.tr()
                      : LocaleKeys.hourly_service_visitTimeHint.tr(),
                  items: selectedShiftHour == null
                      ? []
                      : hourlyState.timeSlotsList.map((e) {
                          return DropdownMenuItem<TimeSlotModel>(
                            value: e,
                            child: Text(e.value ?? ''),
                          );
                        }).toList(),
                  onChanged: selectedShiftHour == null
                      ? null
                      : (val) {
                          setState(() {
                            selectedTimeSlotModel = val;
                            firstVisitDate = null;
                          });
                          if (val != null && val.key != null) {
                            context.read<HourlyContractCubit>().getArrivalTime(
                              timeSlotId: val.key!,
                            );
                          }
                        },
                ),

                if (selectedTimeSlotModel != null) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: context.colors.tertiary.withOpacity(.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      hourlyState.arrivalTime,
                      style: context.textTheme.bodySmall,
                    ),
                  ),
                ],
                CustomDropdownField<int>(
                  label: LocaleKeys.hourly_service_visitsCountLabel.tr(),
                  value: selectedVisit,
                  hint: LocaleKeys.hourly_service_visitsCountHint.tr(),
                  items: hourlyState.numOfVisitsList.map((e) {
                    return DropdownMenuItem<int>(
                      value: e.key != null
                          ? int.tryParse(e.key.toString())
                          : null,
                      child: Text(e.value ?? ''),
                    );
                  }).toList(),
                  onChanged: (val) => setState(() => selectedVisit = val),
                ),

                selectedTimeSlotModel == null
                    ? CustomDatePickerField(
                        label: LocaleKeys.hourly_service_firstVisitDateLabel
                            .tr(),
                        selectedDate: null,
                        onTap: (pickedDate) {},
                      )
                    : CustomDatePickerField(
                        label: LocaleKeys.hourly_service_firstVisitDateLabel
                            .tr(),
                        selectedDate: firstVisitDate,
                        minDate: selectedTimeSlotModel?.minDate,
                        maxDate: selectedTimeSlotModel?.maxDate,
                        enableDays: selectedTimeSlotModel?.enableDays,
                        disableDates: selectedTimeSlotModel?.disableDates,
                        onTap: (pickedDate) {
                          setState(() {
                            firstVisitDate = DateFormat(
                              'dd/MM/yyyy',
                              'en_US',
                            ).format(pickedDate);
                          });
                        },
                      ),
                const SizedBox(height: 8),
                isLoading
                    ? CircularProgressIndicator()
                    : CustomButton(
                        text: LocaleKeys.hourly_service_nextButton.tr(),
                        onPressed: isLoading
                            ? () {}
                            : () {
                                final requestBody =
                                    DynamicHourlyReservationModel(
                                      serviceId: widget.serviceId,
                                      resourceGroupId: selectedNationality,
                                      empCount: selectedWorkersCount,
                                      contractDuration: selectedDuration,
                                      visitShift: selectedShift,
                                      hoursCount: selectedShiftHour,
                                      timeSlotId: selectedTimeSlotModel?.key,
                                      weeklyVisits: selectedVisit,
                                      contractStartDate: firstVisitDate,
                                      days: selectedTimeSlotModel?.enableDays
                                          ?.join(','),
                                    );
                                context
                                    .read<HourlyContractCubit>()
                                    .getAvailableDaysWithDate(
                                      stepId:
                                          widget.currentStepData.stepId ?? '',
                                      requestModel: requestBody,
                                    );
                              },
                      ),
              ],
            ),
          );
        },
      ),
    );
  }
}
