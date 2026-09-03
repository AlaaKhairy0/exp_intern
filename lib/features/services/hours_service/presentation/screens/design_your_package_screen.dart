// import 'package:exp_intern_app/core/helper/build_context_extension.dart';
// import 'package:exp_intern_app/core/routes/routes.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:get/get.dart' hide ContextExtensionss;
// import 'package:intl/intl.dart';
// import '../../../../../core/components/button/button.dart';
// import '../../../../../core/components/custom_drop_down_field.dart';
// import '../../../../../core/utility/all_app_words.dart';
// import '../../../../../core/utility/request_status_enum.dart';
// import '../../../../dynamic_steps/data/models/dynamic_step_model.dart';
// import '../../../../resource_group/presentation/cubit/resource_group_cubit.dart';
// import '../../../../resource_group/presentation/cubit/resource_group_state.dart';
// import '../../data/models/dynamic_hourly_reservation_model.dart';
// import '../../data/models/time_slot_model.dart';
// import '../cubit/hourly_contract_cubit.dart';
// import '../cubit/hourly_contract_states.dart';
// import '../widgets/custom_date_picker_field.dart';
//
// class DesignYourPackageScreen extends StatefulWidget {
//   final String serviceId;
//   final DynamicStepModel currentStepData;
//
//   const DesignYourPackageScreen({
//     super.key,
//     required this.serviceId,
//     required this.currentStepData,
//   });
//
//   @override
//   State<DesignYourPackageScreen> createState() =>
//       _DesignYourPackageScreenState();
// }
//
// class _DesignYourPackageScreenState extends State<DesignYourPackageScreen> {
//   String? selectedWorkersCount;
//   String? selectedNationality;
//   String? selectedShift;
//   String? selectedDuration;
//   String? selectedVisit;
//   String? selectedShiftHour;
//
//   TimeSlotModel? selectedTimeSlotModel;
//   String? firstVisitDate;
//
//   @override
//   void initState() {
//     super.initState();
//     context.read<ResourceGroupCubit>().getResourceGroupsByService(
//       serviceId: widget.serviceId,
//     );
//     context.read<HourlyContractCubit>().getNumberOfWorkers(
//       serviceId: widget.serviceId,
//     );
//     context.read<HourlyContractCubit>().getShifts(serviceId: widget.serviceId);
//     context.read<HourlyContractCubit>().getContractDuration(
//       serviceId: widget.serviceId,
//     );
//     context.read<HourlyContractCubit>().getNumberOfVisits(
//       serviceId: widget.serviceId,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           AppHourlyWords.designYourPackageTitle.tr,
//           style: context.textTheme.titleLarge,
//         ),
//       ),
//       body: BlocConsumer<HourlyContractCubit, HourlyContractState>(
//         listener: (context, hourlyState) {
//           if (hourlyState.availableDaysWithDateStatus ==
//               RequestStatus.success) {
//             final requestBody = DynamicHourlyReservationModel(
//               serviceId: widget.serviceId,
//               resourceGroupId: selectedNationality,
//               empCount: selectedWorkersCount,
//               contractDuration: selectedDuration,
//               visitShift: selectedShift,
//               hoursCount: selectedShiftHour,
//               timeSlotId: selectedTimeSlotModel?.key,
//               weeklyVisits: selectedVisit,
//               contractStartDate: firstVisitDate,
//               days: selectedTimeSlotModel?.enableDays?.join(','),
//             );
//
//             goToScreen(
//               screenNames: ScreenNames.hourlyPackagePromotion,
//               arguments: {
//                 'serviceId': widget.serviceId,
//                 'stepId': widget.currentStepData.stepId,
//                 'requestModel': requestBody,
//                 'cubit': context.read<HourlyContractCubit>(),
//               },
//             );
//           } else if (hourlyState.availableDaysWithDateStatus ==
//               RequestStatus.error) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text(hourlyState.errorMessage ?? 'Error')),
//             );
//           }
//         },
//         builder: (context, hourlyState) {
//           final isLoading =
//               hourlyState.availableDaysWithDateStatus == RequestStatus.loading;
//
//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(20.0),
//             child: Column(
//               spacing: context.heightPct(.02),
//               children: [
//                 BlocBuilder<ResourceGroupCubit, ResourceGroupState>(
//                   builder: (context, resourceState) {
//                     return CustomDropdownField<String>(
//                       label: AppHourlyWords.nationalityLabel.tr,
//                       value: selectedNationality,
//                       hint: AppHourlyWords.nationalityHint.tr,
//                       items: resourceState.resourceGroupsByService.map((e) {
//                         return DropdownMenuItem<String>(
//                           value: e.key,
//                           child: Text(e.value ?? ''),
//                         );
//                       }).toList(),
//                       onChanged: (val) =>
//                           setState(() => selectedNationality = val),
//                     );
//                   },
//                 ),
//
//                 CustomDropdownField<String>(
//                   label: AppHourlyWords.workersCountLabel.tr,
//                   value: selectedWorkersCount,
//                   hint: AppHourlyWords.workersCountHint.tr,
//                   items: hourlyState.numOfWorkersList.map((e) {
//                     return DropdownMenuItem<String>(
//                       value: e.key?.toString(),
//                       child: Text(e.value ?? ''),
//                     );
//                   }).toList(),
//                   onChanged: (val) =>
//                       setState(() => selectedWorkersCount = val),
//                 ),
//
//                 CustomDropdownField<String>(
//                   label: AppHourlyWords.contractDurationLabel.tr,
//                   value: selectedDuration,
//                   hint: AppHourlyWords.contractDurationHint.tr,
//                   items: hourlyState.contractDurationList.map((e) {
//                     return DropdownMenuItem<String>(
//                       value: e.key?.toString(),
//                       child: Text(e.value ?? ''),
//                     );
//                   }).toList(),
//                   onChanged: (val) => setState(() => selectedDuration = val),
//                 ),
//
//                 CustomDropdownField<String>(
//                   label: AppHourlyWords.shiftsLabel.tr,
//                   value: selectedShift,
//                   hint: AppHourlyWords.shiftsHint.tr,
//                   items: hourlyState.shiftsList.map((e) {
//                     return DropdownMenuItem<String>(
//                       value: e.key?.toString(),
//                       child: Text(e.value ?? ''),
//                     );
//                   }).toList(),
//                   onChanged: (val) {
//                     setState(() {
//                       selectedShift = val;
//                       selectedShiftHour = null;
//                       selectedTimeSlotModel = null;
//                       firstVisitDate = null;
//                     });
//                     if (val != null) {
//                       context.read<HourlyContractCubit>().getShiftHours(
//                         serviceId: widget.serviceId,
//                         shift: val,
//                       );
//                     }
//                   },
//                 ),
//
//                 CustomDropdownField<String>(
//                   label: AppHourlyWords.visitDurationLabel.tr,
//                   value: selectedShiftHour,
//                   hint: selectedShift == null
//                       ? AppHourlyWords.visitDurationHintFirst.tr
//                       : AppHourlyWords.visitDurationHint.tr,
//                   items: selectedShift == null
//                       ? []
//                       : hourlyState.shiftHoursList.map((e) {
//                           return DropdownMenuItem<String>(
//                             value: e.key?.toString(),
//                             child: Text(e.value ?? ''),
//                           );
//                         }).toList(),
//                   onChanged: selectedShift == null
//                       ? null
//                       : (val) {
//                           setState(() {
//                             selectedShiftHour = val;
//                             selectedTimeSlotModel = null;
//                             firstVisitDate = null;
//                           });
//                           if (val != null && selectedShift != null) {
//                             // context.read<HourlyContractCubit>().getTimeSlots(
//                             //   serviceId: widget.serviceId,
//                             //   stepId: widget.currentStepData.stepId ?? '',
//                             //   shift: selectedShift!,
//                             //   hours: val,
//                             // );
//                           }
//                         },
//                 ),
//
//                 CustomDropdownField<TimeSlotModel>(
//                   label: AppHourlyWords.visitTimeLabel.tr,
//                   value: selectedTimeSlotModel,
//                   hint: selectedShiftHour == null
//                       ? AppHourlyWords.visitTimeHintFirst.tr
//                       : AppHourlyWords.visitTimeHint.tr,
//                   items: selectedShiftHour == null
//                       ? []
//                       : hourlyState.timeSlotsList.map((e) {
//                           return DropdownMenuItem<TimeSlotModel>(
//                             value: e,
//                             child: Text(e.value ?? ''),
//                           );
//                         }).toList(),
//                   onChanged: selectedShiftHour == null
//                       ? null
//                       : (val) {
//                           setState(() {
//                             selectedTimeSlotModel = val;
//                             firstVisitDate = null;
//                           });
//                           if (val != null && val.key != null) {
//                             context.read<HourlyContractCubit>().getArrivalTime(
//                               timeSlotId: val.key!,
//                             );
//                           }
//                         },
//                 ),
//
//                 if (selectedTimeSlotModel != null) ...[
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: context.colors.tertiary.withOpacity(.3),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Text(
//                       hourlyState.arrivalTime,
//                       style: context.textTheme.bodySmall,
//                     ),
//                   ),
//                 ],
//                 CustomDropdownField<String>(
//                   label: AppHourlyWords.visitsCountLabel.tr,
//                   value: selectedVisit,
//                   hint: AppHourlyWords.visitsCountHint.tr,
//                   items: hourlyState.numOfVisitsList.map((e) {
//                     return DropdownMenuItem<String>(
//                       value: e.key?.toString(),
//                       child: Text(e.value ?? ''),
//                     );
//                   }).toList(),
//                   onChanged: (val) => setState(() => selectedVisit = val),
//                 ),
//
//                 selectedTimeSlotModel == null
//                     ? CustomDatePickerField(
//                         label: AppHourlyWords.firstVisitDateLabel.tr,
//                         selectedDate: null,
//                         onTap: (pickedDate) {},
//                       )
//                     : CustomDatePickerField(
//                         label: AppHourlyWords.firstVisitDateLabel.tr,
//                         selectedDate: firstVisitDate,
//                         minDate: selectedTimeSlotModel?.minDate,
//                         maxDate: selectedTimeSlotModel?.maxDate,
//                         enableDays: selectedTimeSlotModel?.enableDays,
//                         disableDates: selectedTimeSlotModel?.disableDates,
//                         onTap: (pickedDate) {
//                           setState(() {
//                             firstVisitDate = DateFormat(
//                               'dd/MM/yyyy',
//                               'en_US',
//                             ).format(pickedDate);
//                           });
//                         },
//                       ),
//                 const SizedBox(height: 8),
//                 isLoading
//                     ? CircularProgressIndicator()
//                     : CustomButton(
//                         text: AppHourlyWords.nextButton.tr,
//                         onPressed: isLoading
//                             ? () {}
//                             : () {
//                                 final requestBody =
//                                     DynamicHourlyReservationModel(
//                                       serviceId: widget.serviceId,
//                                       resourceGroupId: selectedNationality,
//                                       empCount: selectedWorkersCount,
//                                       contractDuration: selectedDuration,
//                                       visitShift: selectedShift,
//                                       hoursCount: selectedShiftHour,
//                                       timeSlotId: selectedTimeSlotModel?.key,
//                                       weeklyVisits: selectedVisit,
//                                       contractStartDate: firstVisitDate,
//                                       days: selectedTimeSlotModel?.enableDays
//                                           ?.join(','),
//                                     );
//                                 context
//                                     .read<HourlyContractCubit>()
//                                     .getAvailableDaysWithDate(
//                                       // stepId:
//                                       //     widget.currentStepData.stepId ?? '',
//                                       requestModel: requestBody,
//                                     );
//                               },
//                       ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
