import 'package:exp_intern_app/core/base/request_status_enum.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/utils/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/custom_date_picker.dart';
import '../../../../dynamic_steps/data/models/dynamic_step_model.dart';
import '../../../../dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart';
import '../../../../dynamic_steps/presentation/cubit/dynamic_steps_state.dart';
import '../../../../resource_group/presentation/cubit/resource_group_cubit.dart';
import '../../../../resource_group/presentation/cubit/resource_group_state.dart';
import '../../data/models/time_slot_model.dart';
import '../../data/models/dynamic_hourly_reservation_model.dart';
import '../cubit/hourly_contract_cubit.dart';
import '../cubit/hourly_contract_states.dart';
import '../widgets/fixed_package_card.dart';
import '../widgets/custom_horizontal_selector.dart';
import '../../../../../generated/locale_keys.g.dart';

class FixedPackagesScreen extends StatefulWidget {
  final String serviceId;
  final DynamicStepModel currentStepData;

  const FixedPackagesScreen({
    super.key,
    required this.serviceId,
    required this.currentStepData,
  });

  @override
  State<FixedPackagesScreen> createState() => _FixedPackagesScreenState();
}

class _FixedPackagesScreenState extends State<FixedPackagesScreen> {
  String? selectedNationality;
  int? selectedShift;
  int? selectedShiftHour;
  TimeSlotModel? selectedTimeSlotModel;
  int? selectedContactDuration;

  DynamicHourlyReservationModel? packageReservationModel;

  @override
  void initState() {
    super.initState();
    context.read<ResourceGroupCubit>().getResourceGroupsByService(
      serviceId: widget.serviceId,
    );
    context.read<HourlyContractCubit>().getShifts(serviceId: widget.serviceId);
    context.read<HourlyContractCubit>().getContractDuration(
      serviceId: widget.serviceId,
    );
  }

  void _fetchFixedPackages() {
    if (selectedNationality != null && selectedShift != null) {
      context.read<HourlyContractCubit>().getFixedPackages(
        stepId: widget.currentStepData.stepId ?? '',
        nationalityId: selectedNationality!,
        shift: selectedShift!,
      );
    }
  }

  void _triggerLocalFiltering({
    int? currentShiftHour,
    int? currentDuration,
    String? currentTimeSlotId,
  }) {
    context.read<HourlyContractCubit>().filterPackagesLocal(
      selectedShiftHour: currentShiftHour ?? selectedShiftHour,
      selectedContractDuration: currentDuration ?? selectedContactDuration,
      selectedTimeSlotId: currentTimeSlotId ?? selectedTimeSlotModel?.key,
    );
  }

  @override
  Widget build(BuildContext context) {
    final resourceState = context.watch<ResourceGroupCubit>().state;
    final hourlyState = context.watch<HourlyContractCubit>().state;

    final bool isDataLoading =
        resourceState.resourceGroupsByServiceStatus == RequestStatus.loading ||
        hourlyState.shiftsStatus == RequestStatus.loading ||
        hourlyState.fixedPackagesStatus == RequestStatus.loading;

    return MultiBlocListener(
      listeners: [
        BlocListener<ResourceGroupCubit, ResourceGroupState>(
          listenWhen: (previous, current) =>
              previous.resourceGroupsByServiceStatus !=
              current.resourceGroupsByServiceStatus,
          listener: (context, state) {
            if (state.resourceGroupsByServiceStatus == RequestStatus.success &&
                selectedNationality == null &&
                state.resourceGroupsByService.isNotEmpty) {
              setState(() {
                selectedNationality = state.resourceGroupsByService.first.key;
              });
              _fetchFixedPackages();
            }
          },
        ),

        BlocListener<HourlyContractCubit, HourlyContractState>(
          listenWhen: (previous, current) =>
              previous.shiftsStatus != current.shiftsStatus ||
              previous.shiftHoursStatus != current.shiftHoursStatus ||
              previous.timeSlotsStatus != current.timeSlotsStatus ||
              previous.contractDurationStatus !=
                  current.contractDurationStatus ||
              previous.availableDaysWithDateStatus !=
                  current.availableDaysWithDateStatus,
          listener: (context, state) {
            if (state.shiftsStatus == RequestStatus.success &&
                selectedShift == null &&
                state.shiftsList.isNotEmpty) {
              final firstKey = state.shiftsList.first.key;
              final initialShift = firstKey != null
                  ? int.tryParse(firstKey.toString())
                  : null;
              if (initialShift != null) {
                setState(() => selectedShift = initialShift);
                context.read<HourlyContractCubit>().getShiftHours(
                  serviceId: widget.serviceId,
                  shift: initialShift,
                );
                _fetchFixedPackages();
              }
            }

            if (state.shiftHoursStatus == RequestStatus.success &&
                selectedShiftHour == null &&
                state.shiftHoursList.isNotEmpty) {
              final firstKey = state.shiftHoursList.first.key;
              final initialHour = firstKey != null
                  ? int.tryParse(firstKey.toString())
                  : null;
              if (initialHour != null && selectedShift != null) {
                setState(() => selectedShiftHour = initialHour);
                context.read<HourlyContractCubit>().getTimeSlots(
                  serviceId: widget.serviceId,
                  stepId: widget.currentStepData.stepId ?? '',
                  shift: selectedShift!,
                  hours: initialHour,
                );
                _triggerLocalFiltering(currentShiftHour: initialHour);
              }
            }

            if (state.timeSlotsStatus == RequestStatus.success &&
                selectedTimeSlotModel == null &&
                state.timeSlotsList.isNotEmpty) {
              final initialTimeSlot = state.timeSlotsList.first;
              setState(() => selectedTimeSlotModel = initialTimeSlot);
              if (initialTimeSlot.key != null) {
                context.read<HourlyContractCubit>().getArrivalTime(
                  timeSlotId: initialTimeSlot.key!,
                );
                _triggerLocalFiltering(currentTimeSlotId: initialTimeSlot.key);
              }
            }

            if (state.contractDurationStatus == RequestStatus.success &&
                selectedContactDuration == null &&
                state.contractDurationList.isNotEmpty) {
              final firstKey = state.contractDurationList.first.key;
              final initialDuration = firstKey != null
                  ? int.tryParse(firstKey.toString())
                  : null;
              setState(() {
                selectedContactDuration = initialDuration;
              });
              _triggerLocalFiltering(currentDuration: initialDuration);
            }

            if (state.availableDaysWithDateStatus == RequestStatus.success) {
              Navigator.of(context, rootNavigator: true).pop();
              Navigator.pushNamed(
                context,
                RoutesManager.hourlyPackagePromotion,
                arguments: {
                  'serviceId': widget.serviceId,
                  'stepId': widget.currentStepData.stepId,
                  'requestModel': packageReservationModel,
                  'cubit': context.read<HourlyContractCubit>(),
                },
              );
            }

            if (state.availableDaysWithDateStatus == RequestStatus.error) {
              Navigator.of(context, rootNavigator: true).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage ?? 'Error')),
              );
            }
          },
        ),

        BlocListener<DynamicStepsCubit, DynamicStepsState>(
          listenWhen: (previous, current) =>
              previous.getStepStatus != current.getStepStatus,
          listener: (context, state) {
            if (state.getStepStatus == RequestStatus.error) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state.errorMessage ??
                        'حدث خطأ أثناء الانتقال للخطوة التالية',
                  ),
                  backgroundColor: AppColors.error,
                ),
              );
            }

            if (state.getStepStatus == RequestStatus.success) {
              Navigator.pop(context);
              context.read<DynamicStepsCubit>().resetStatus();
              if (state.currentStepData?.name != null) {
                if (state.currentStepData?.stepType == 6) {
                  if (state.currentStepData?.name == 'SelectCalender') {
                    CustomDatePickerService.show(
                      context: context,
                      minDate: selectedTimeSlotModel?.minDate,
                      maxDate: selectedTimeSlotModel?.maxDate,
                      enableDays: selectedTimeSlotModel?.enableDays,
                      disableDates: selectedTimeSlotModel?.disableDates,
                      onDateSelected: (pickedDate) {
                        final formattedDate = DateFormat(
                          'dd/MM/yyyy',
                          'en_US',
                        ).format(pickedDate);

                        setState(() {
                          packageReservationModel = packageReservationModel
                              ?.copyWith(contractStartDate: formattedDate);
                        });

                        if (packageReservationModel != null) {
                          context
                              .read<HourlyContractCubit>()
                              .getAvailableDaysWithDate(
                                stepId: widget.currentStepData.stepId ?? '',
                                requestModel: packageReservationModel!,
                              );
                        }
                      },
                    );
                  }
                } else {
                  Navigator.pushNamed(
                    context,
                    state.currentStepData!.name!,
                    arguments: {
                      'serviceId': widget.serviceId,
                      'stepData': state.currentStepData,
                    },
                  );
                }
              }
            }
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            LocaleKeys.hourly_service_fixedPackagesTitle.tr(),
            style: context.textTheme.titleLarge,
          ),
          centerTitle: true,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.pushNamed(
              context,
              RoutesManager.designYourPackage,
              arguments: {
                'serviceId': widget.serviceId,
                'stepId': widget.currentStepData.stepId,
              },
            );
          },
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          label: Text(LocaleKeys.hourly_service_designYourPackageBtn.tr()),
        ),
        body: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    BlocBuilder<ResourceGroupCubit, ResourceGroupState>(
                      buildWhen: (previous, current) =>
                          previous.resourceGroupsByService !=
                          current.resourceGroupsByService,
                      builder: (context, resourceState) {
                        if (resourceState.resourceGroupsByService.isEmpty) {
                          return const SizedBox(
                            child: Text('عفوا لا يوجد بيانات حاليا'),
                          );
                        }

                        final nationalitiesNames = resourceState
                            .resourceGroupsByService
                            .map((e) => e.value ?? '')
                            .toList();

                        return CustomHorizontalSelector(
                          title: LocaleKeys.hourly_service_nationalityLabel
                              .tr(),
                          items: nationalitiesNames,
                          onSelected: (selectedName) {
                            final selectedModel = resourceState
                                .resourceGroupsByService
                                .firstWhere((e) => e.value == selectedName);
                            setState(
                              () => selectedNationality = selectedModel.key,
                            );
                            _fetchFixedPackages();
                          },
                        );
                      },
                    ),

                    BlocBuilder<HourlyContractCubit, HourlyContractState>(
                      buildWhen: (previous, current) =>
                          previous.shiftsList != current.shiftsList,
                      builder: (context, hourlyState) {
                        if (hourlyState.shiftsList.isEmpty)
                          return const SizedBox();

                        final shiftsNames = hourlyState.shiftsList
                            .map((e) => e.value ?? '')
                            .toList();

                        return CustomHorizontalSelector(
                          title: LocaleKeys.hourly_service_shiftsLabel.tr(),
                          items: shiftsNames,
                          onSelected: (selectedName) {
                            final selectedModel = hourlyState.shiftsList
                                .firstWhere((e) => e.value == selectedName);
                            final val = selectedModel.key != null
                                ? int.tryParse(selectedModel.key.toString())
                                : null;

                            setState(() {
                              selectedShift = val;
                              selectedShiftHour = null;
                              selectedTimeSlotModel = null;
                            });

                            if (val != null) {
                              context.read<HourlyContractCubit>().getShiftHours(
                                serviceId: widget.serviceId,
                                shift: val,
                              );
                              _fetchFixedPackages();
                            }
                          },
                        );
                      },
                    ),

                    BlocBuilder<HourlyContractCubit, HourlyContractState>(
                      buildWhen: (previous, current) =>
                          previous.shiftHoursList != current.shiftHoursList,
                      builder: (context, hourlyState) {
                        if (selectedShiftHour == null ||
                            hourlyState.shiftHoursList.isEmpty) {
                          return const SizedBox();
                        }

                        final hoursNames = hourlyState.shiftHoursList
                            .map((e) => e.value ?? '')
                            .toList();

                        return CustomHorizontalSelector(
                          title: LocaleKeys.hourly_service_visitDurationLabel
                              .tr(),
                          items: hoursNames,
                          onSelected: (selectedName) {
                            final selectedModel = hourlyState.shiftHoursList
                                .firstWhere((e) => e.value == selectedName);
                            final val = selectedModel.key != null
                                ? int.tryParse(selectedModel.key.toString())
                                : null;

                            setState(() {
                              selectedShiftHour = val;
                              selectedTimeSlotModel = null;
                            });

                            if (val != null && selectedShift != null) {
                              context.read<HourlyContractCubit>().getTimeSlots(
                                serviceId: widget.serviceId,
                                stepId: widget.currentStepData.stepId ?? '',
                                shift: selectedShift!,
                                hours: val,
                              );
                              _triggerLocalFiltering(
                                currentShiftHour: val,
                                currentTimeSlotId: '',
                              );
                            }
                          },
                        );
                      },
                    ),

                    BlocBuilder<HourlyContractCubit, HourlyContractState>(
                      buildWhen: (previous, current) =>
                          previous.timeSlotsList != current.timeSlotsList,
                      builder: (context, hourlyState) {
                        if (selectedTimeSlotModel == null ||
                            hourlyState.timeSlotsList.isEmpty) {
                          return const SizedBox();
                        }

                        final timeSlotsNames = hourlyState.timeSlotsList
                            .map((e) => e.value ?? '')
                            .toList();

                        return CustomHorizontalSelector(
                          title: LocaleKeys.hourly_service_visitTimeLabel.tr(),
                          items: timeSlotsNames,
                          onSelected: (selectedName) {
                            final selectModel = hourlyState.timeSlotsList
                                .firstWhere((e) => e.value == selectedName);
                            setState(() => selectedTimeSlotModel = selectModel);

                            if (selectModel.key != null) {
                              context
                                  .read<HourlyContractCubit>()
                                  .getArrivalTime(timeSlotId: selectModel.key!);
                              _triggerLocalFiltering(
                                currentTimeSlotId: selectModel.key,
                              );
                            }
                          },
                        );
                      },
                    ),

                    BlocBuilder<HourlyContractCubit, HourlyContractState>(
                      buildWhen: (previous, current) =>
                          previous.arrivalTime != current.arrivalTime,
                      builder: (context, hourlyState) {
                        if (selectedTimeSlotModel == null ||
                            hourlyState.arrivalTime.isEmpty) {
                          return const SizedBox();
                        }
                        return Text(
                          hourlyState.arrivalTime,
                          style: context.textTheme.bodySmall,
                        );
                      },
                    ),
                    context.verticalSpace(6),

                    BlocBuilder<HourlyContractCubit, HourlyContractState>(
                      buildWhen: (previous, current) =>
                          previous.contractDurationList !=
                          current.contractDurationList,
                      builder: (context, hourlyState) {
                        if (hourlyState.contractDurationList.isEmpty) {
                          return const SizedBox();
                        }

                        final contactDurationNames = hourlyState
                            .contractDurationList
                            .map((e) => e.value ?? '')
                            .toList();

                        return CustomHorizontalSelector(
                          title: LocaleKeys.hourly_service_contractDurationLabel
                              .tr(),
                          items: contactDurationNames,
                          onSelected: (selectedName) {
                            final contractDuration = hourlyState
                                .contractDurationList
                                .firstWhere((e) => e.value == selectedName);
                            final val = contractDuration.key != null
                                ? int.tryParse(contractDuration.key.toString())
                                : null;
                            setState(() {
                              selectedContactDuration = val;
                            });
                            _triggerLocalFiltering(currentDuration: val);
                          },
                        );
                      },
                    ),

                    const SizedBox(height: 16),

                    BlocBuilder<HourlyContractCubit, HourlyContractState>(
                      buildWhen: (previous, current) =>
                          previous.filteredPackages !=
                              current.filteredPackages ||
                          previous.fixedPackagesStatus !=
                              current.fixedPackagesStatus,
                      builder: (context, state) {
                        if (state.filteredPackages.isEmpty) {
                          if (state.fixedPackagesStatus ==
                              RequestStatus.success) {
                            return Center(
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Text(
                                  LocaleKeys
                                      .hourly_service_noMatchingPackagesAvailable
                                      .tr(),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            );
                          }
                          return const SizedBox();
                        }

                        final packagesList = state.filteredPackages;

                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: packagesList.length,
                          itemBuilder: (context, index) {
                            final package = packagesList[index];
                            return FixedPackageCard(
                              package: package,
                              packageProperties:
                                  state.fixedPackages?.packageProperties,
                              isInitiallyExpanded: false,
                              onTap: () {
                                packageReservationModel =
                                    DynamicHourlyReservationModel(
                                      selectedHourlyPricingId:
                                          package.selectedHourlyPricingId,
                                      serviceId: widget.serviceId,
                                      resourceGroupId: selectedNationality,
                                      empCount: package.employeeNumber,
                                      contractDuration: selectedContactDuration,
                                      visitShift: selectedShift,
                                      hoursCount: selectedShiftHour,
                                      timeSlotId: selectedTimeSlotModel?.key,
                                      weeklyVisits: package.weeklyVisits,
                                      days: selectedTimeSlotModel?.enableDays
                                          ?.join(','),
                                    );

                                context
                                    .read<DynamicStepsCubit>()
                                    .executeStepAction(
                                      controller:
                                          widget.currentStepData.controller ??
                                          '',
                                      action:
                                          widget.currentStepData.action ?? '',
                                      httpMethod:
                                          widget.currentStepData.httpMethod ??
                                          'Post',
                                      queryParameters: {
                                        'selectedPricingId':
                                            package.selectedHourlyPricingId,
                                        'stepId': widget.currentStepData.stepId,
                                      },
                                    );
                              },
                            );
                          },
                        );
                      },
                    ),
                    context.verticalSpace(100),
                  ],
                ),
              ),
              if (isDataLoading)
                const SizedBox.expand(
                  child: AbsorbPointer(
                    child: ColoredBox(
                      color: Colors.black12,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
