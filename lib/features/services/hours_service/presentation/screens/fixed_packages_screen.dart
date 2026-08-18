import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/base/request_status_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/build_context_extension.dart';
import '../../../../../core/utils/routes_manager.dart';
import '../../../../../core/widgets/custom_date_picker.dart';
import '../../../../../core/widgets/loading_overlay.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../../../../my_app.dart';
import '../../../../dynamic_steps/data/models/dynamic_step_model.dart';
import '../../../../dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart';
import '../../../../dynamic_steps/presentation/cubit/dynamic_steps_state.dart';
import '../../../../resource_group/presentation/cubit/resource_group_cubit.dart';
import '../../../../resource_group/presentation/cubit/resource_group_state.dart';
import '../cubit/hourly_contract_cubit.dart';
import '../cubit/hourly_contract_states.dart';
import '../widgets/custom_horizontal_selector.dart';
import '../widgets/fixed_package_card.dart';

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

class _FixedPackagesScreenState extends State<FixedPackagesScreen>
    with RouteAware {
  @override
  void initState() {
    super.initState();
    _initData();
  }

  bool _isCurrentRoute = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPushNext() => _isCurrentRoute = false;

  @override
  void didPopNext() => _isCurrentRoute = true;

  void _initData() {
    context.read<ResourceGroupCubit>().getResourceGroupsByService(
      serviceId: widget.serviceId,
    );
    context.read<HourlyContractCubit>()
      ..getShifts(serviceId: widget.serviceId)
      ..getContractDuration(serviceId: widget.serviceId);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        _listenToResourceGroup(),
        _listenToHourlyContract(),
        _listenToDynamicSteps(),
      ],
      child: BlocBuilder<HourlyContractCubit, HourlyContractState>(
        builder: (context, hourlyState) {
          final resourceState = context.watch<ResourceGroupCubit>().state;
          final dynamicStepState = context.watch<DynamicStepsCubit>().state;

          final bool isDataLoading =
              resourceState.resourceGroupsByServiceStatus ==
                  RequestStatus.loading ||
              hourlyState.shiftsStatus == RequestStatus.loading ||
              hourlyState.fixedPackagesStatus == RequestStatus.loading ||
              hourlyState.availableDaysWithDateStatus ==
                  RequestStatus.loading ||
              dynamicStepState.getStepStatus == RequestStatus.loading;

          return LoadingOverlay(
            isLoading: isDataLoading,
            child: Scaffold(
              appBar: AppBar(
                title: Text(
                  LocaleKeys.hourly_service_fixedPackagesTitle.tr(),
                  style: context.textTheme.titleLarge,
                ),
                centerTitle: true,
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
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
                label: Text(
                  LocaleKeys.hourly_service_designYourPackageBtn.tr(),
                ),
              ),
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildNationalitySelector(),
                      _buildShiftSelector(),
                      _buildShiftHoursSelector(),
                      _buildTimeSlotsSelector(),
                      _buildArrivalTimeText(hourlyState),
                      context.verticalSpace(6),
                      _buildContractDurationSelector(),
                      context.verticalSpace(16),
                      _buildPackagesList(hourlyState),
                      context.verticalSpace(100),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  BlocListener _listenToResourceGroup() {
    return BlocListener<ResourceGroupCubit, ResourceGroupState>(
      listenWhen: (p, c) =>
          p.resourceGroupsByServiceStatus != c.resourceGroupsByServiceStatus,
      listener: (context, state) {
        if (state.resourceGroupsByServiceStatus == RequestStatus.success &&
            state.resourceGroupsByService.isNotEmpty) {
          final firstNationality = state.resourceGroupsByService.first.key;
          context.read<HourlyContractCubit>().updateSelectedNationality(
            firstNationality,
            stepId: widget.currentStepData.stepId,
          );
        }
      },
    );
  }

  BlocListener _listenToHourlyContract() {
    return BlocListener<HourlyContractCubit, HourlyContractState>(
      listenWhen: (p, c) =>
          p.shiftsStatus != c.shiftsStatus ||
          p.availableDaysWithDateStatus != c.availableDaysWithDateStatus,
      listener: (context, state) {
        if (state.shiftsStatus == RequestStatus.success &&
            state.selectedShift == null &&
            state.shiftsList.isNotEmpty) {
          final firstKey = state.shiftsList.first.key;
          if (firstKey != null) {
            context.read<HourlyContractCubit>().updateSelectedShift(
              shiftKey: firstKey,
              serviceId: widget.serviceId,
              stepId: widget.currentStepData.stepId,
              autoSelectNext: true,
            );
          }
        }

        if (state.availableDaysWithDateStatus == RequestStatus.success) {
          Navigator.pushNamed(
            context,
            RoutesManager.hourlyPackagePromotion,
            arguments: {
              'serviceId': widget.serviceId,
              'stepId': widget.currentStepData.stepId,
              'requestModel': state.packageReservationModel,
              'cubit': context.read<HourlyContractCubit>(),
            },
          );
        }

        if (state.availableDaysWithDateStatus == RequestStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Error')),
          );
        }
      },
    );
  }

  BlocListener _listenToDynamicSteps() {
    return BlocListener<DynamicStepsCubit, DynamicStepsState>(
      listenWhen: (p, c) =>
          _isCurrentRoute && (p.getStepStatus != c.getStepStatus),
      listener: (context, state) {
        if (state.getStepStatus == RequestStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.errorMessage ?? 'حدث خطأ أثناء الانتقال للخطوة التالية',
              ),
              backgroundColor: AppColors.error,
            ),
          );
        }

        if (state.getStepStatus == RequestStatus.success &&
            state.currentStepData != null) {
          context.read<DynamicStepsCubit>().resetStatus();

          if (state.currentStepData!.stepType == 6 &&
              state.currentStepData!.name == 'SelectCalender') {
            _showDatePicker(context);
          } else if (state.currentStepData!.name != null) {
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
      },
    );
  }

  void _showDatePicker(BuildContext context) {
    final hourlyCubit = context.read<HourlyContractCubit>();
    final selectedSlot = hourlyCubit.state.selectedTimeSlotModel;

    CustomDatePickerService.show(
      context: context,
      minDate: selectedSlot?.minDate,
      maxDate: selectedSlot?.maxDate,
      enableDays: selectedSlot?.enableDays,
      disableDates: selectedSlot?.disableDates,
      onDateSelected: (pickedDate) {
        final formattedDate = DateFormat(
          'dd/MM/yyyy',
          'en_US',
        ).format(pickedDate);
        hourlyCubit.selectStartDateAndFetchDays(
          formattedDate: formattedDate,
          stepId: widget.currentStepData.stepId ?? '',
        );
      },
    );
  }

  Widget _buildNationalitySelector() {
    return BlocBuilder<ResourceGroupCubit, ResourceGroupState>(
      buildWhen: (p, c) =>
          p.resourceGroupsByService != c.resourceGroupsByService,
      builder: (context, state) {
        if (state.resourceGroupsByService.isEmpty) {
          return const SizedBox(child: Text('عفوا لا يوجد بيانات حاليا'));
        }
        return CustomHorizontalSelector(
          title: LocaleKeys.hourly_service_nationalityLabel.tr(),
          items: state.resourceGroupsByService
              .map((e) => e.value ?? '')
              .toList(),
          onSelected: (selectedName) {
            final model = state.resourceGroupsByService.firstWhere(
              (e) => e.value == selectedName,
            );
            context.read<HourlyContractCubit>().updateSelectedNationality(
              model.key,
              stepId: widget.currentStepData.stepId,
            );
          },
        );
      },
    );
  }

  Widget _buildShiftSelector() {
    return BlocBuilder<HourlyContractCubit, HourlyContractState>(
      buildWhen: (p, c) => p.shiftsList != c.shiftsList,
      builder: (context, state) {
        if (state.shiftsList.isEmpty) return const SizedBox.shrink();
        return CustomHorizontalSelector(
          title: LocaleKeys.hourly_service_shiftsLabel.tr(),
          items: state.shiftsList.map((e) => e.value ?? '').toList(),
          onSelected: (selectedName) {
            final model = state.shiftsList.firstWhere(
              (e) => e.value == selectedName,
            );
            context.read<HourlyContractCubit>().updateSelectedShift(
              shiftKey: model.key,
              serviceId: widget.serviceId,
              stepId: widget.currentStepData.stepId,
              autoSelectNext: true,
            );
          },
        );
      },
    );
  }

  Widget _buildShiftHoursSelector() {
    return BlocBuilder<HourlyContractCubit, HourlyContractState>(
      buildWhen: (p, c) =>
          p.shiftHoursList != c.shiftHoursList ||
          p.selectedShiftHour != c.selectedShiftHour,
      builder: (context, state) {
        if (state.selectedShiftHour == null || state.shiftHoursList.isEmpty) {
          return const SizedBox.shrink();
        }
        return CustomHorizontalSelector(
          title: LocaleKeys.hourly_service_visitDurationLabel.tr(),
          items: state.shiftHoursList.map((e) => e.value ?? '').toList(),
          onSelected: (selectedName) {
            final model = state.shiftHoursList.firstWhere(
              (e) => e.value == selectedName,
            );
            context.read<HourlyContractCubit>().updateSelectedShiftHour(
              hourKey: model.key,
              serviceId: widget.serviceId,
              stepId: widget.currentStepData.stepId,
              autoSelectNext: true,
            );
          },
        );
      },
    );
  }

  Widget _buildTimeSlotsSelector() {
    return BlocBuilder<HourlyContractCubit, HourlyContractState>(
      buildWhen: (p, c) =>
          p.timeSlotsList != c.timeSlotsList ||
          p.selectedTimeSlotModel != c.selectedTimeSlotModel,
      builder: (context, state) {
        if (state.selectedTimeSlotModel == null || state.timeSlotsList.isEmpty)
          return const SizedBox.shrink();
        return CustomHorizontalSelector(
          title: LocaleKeys.hourly_service_visitTimeLabel.tr(),
          items: state.timeSlotsList.map((e) => e.value ?? '').toList(),
          onSelected: (selectedName) {
            final model = state.timeSlotsList.firstWhere(
              (e) => e.value == selectedName,
            );
            context.read<HourlyContractCubit>().updateSelectedTimeSlot(model);
          },
        );
      },
    );
  }

  Widget _buildArrivalTimeText(HourlyContractState state) {
    if (state.selectedTimeSlotModel == null || state.arrivalTime.isEmpty) {
      return const SizedBox.shrink();
    }
    return Text(state.arrivalTime, style: context.textTheme.bodySmall);
  }

  Widget _buildContractDurationSelector() {
    return BlocBuilder<HourlyContractCubit, HourlyContractState>(
      buildWhen: (p, c) => p.contractDurationList != c.contractDurationList,
      builder: (context, state) {
        if (state.contractDurationList.isEmpty) return const SizedBox.shrink();
        return CustomHorizontalSelector(
          title: LocaleKeys.hourly_service_contractDurationLabel.tr(),
          items: state.contractDurationList.map((e) => e.value ?? '').toList(),
          onSelected: (selectedName) {
            final model = state.contractDurationList.firstWhere(
              (e) => e.value == selectedName,
            );
            context.read<HourlyContractCubit>().updateContractDuration(
              model.key,
            );
          },
        );
      },
    );
  }

  Widget _buildPackagesList(HourlyContractState state) {
    if (state.filteredPackages.isEmpty) {
      if (state.fixedPackagesStatus == RequestStatus.success) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              LocaleKeys.hourly_service_noMatchingPackagesAvailable.tr(),
              textAlign: TextAlign.center,
            ),
          ),
        );
      }
      return const SizedBox.shrink();
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: state.filteredPackages.length,
      itemBuilder: (context, index) {
        final package = state.filteredPackages[index];
        return FixedPackageCard(
          package: package,
          packageProperties: state.fixedPackages?.packageProperties,
          isInitiallyExpanded: false,
          onTap: () {
            context.read<HourlyContractCubit>().prepareReservation(
              package: package,
              serviceId: widget.serviceId,
            );

            context.read<DynamicStepsCubit>().executeStepAction(
              controller: widget.currentStepData.controller ?? '',
              action: widget.currentStepData.action ?? '',
              httpMethod: widget.currentStepData.httpMethod ?? 'Post',
              queryParameters: {
                'selectedPricingId': package.selectedHourlyPricingId,
                'stepId': widget.currentStepData.stepId,
              },
            );
          },
        );
      },
    );
  }
}
