// import 'package:exp_intern_app/core/helper/build_context_extension.dart';
// import 'package:exp_intern_app/core/utility/all_app_words.dart';
// import 'package:exp_intern_app/features/services/hours_service/data/models/dynamic_hourly_reservation_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:get/get.dart' hide ContextExtensionss;
// import '../../../../../core/components/button/button.dart';
// import '../../../../../core/utility/request_status_enum.dart';
// import '../../../../dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart';
// import '../../../../dynamic_steps/presentation/cubit/dynamic_steps_state.dart';
// import '../../data/models/available_day_with_date_model.dart';
// import '../cubit/hourly_contract_cubit.dart';
// import '../cubit/hourly_contract_states.dart';
// import '../widgets/coupon_section.dart';
// import '../widgets/package_card.dart';
// import '../widgets/preferred_days_section.dart';
//
// class HourlyPackagePromotionScreen extends StatefulWidget {
//   final String serviceId;
//   final String stepId;
//   final DynamicHourlyReservationModel requestModel;
//
//   const HourlyPackagePromotionScreen({
//     super.key,
//     required this.serviceId,
//     required this.stepId,
//     required this.requestModel,
//   });
//
//   @override
//   State<HourlyPackagePromotionScreen> createState() =>
//       _HourlyPackagePromotionScreenState();
// }
//
// class _HourlyPackagePromotionScreenState
//     extends State<HourlyPackagePromotionScreen> {
//   bool _isSubmittingPackage = false;
//   List<String> selectedDates = [];
//   final TextEditingController couponController = TextEditingController();
//   late DynamicHourlyReservationModel updatedRequestModel;
//
//   @override
//   void initState() {
//     super.initState();
//     updatedRequestModel = widget.requestModel;
//     context.read<DynamicStepsCubit>().resetStatus();
//     context.read<DynamicStepsCubit>().getStepDetailsByActionName(
//       serviceType: 2,
//       actionName: 'HourlyPackagePromotion',
//       stepId: widget.stepId,
//     );
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final state = context.read<HourlyContractCubit>().state;
//       if (state.availableDaysWithDateList.isNotEmpty && selectedDates.isEmpty) {
//         _selectFirstDayDefault(
//           state.availableDaysWithDateList.first.date ?? '',
//         );
//       }
//     });
//   }
//
//   void _selectFirstDayDefault(String firstDate) {
//     if (firstDate.isEmpty) return;
//
//     setState(() {
//       selectedDates = [firstDate];
//     });
//
//     if ((widget.requestModel.weeklyVisits ?? 1) == 1) {
//       _triggerHourlyPricing();
//     }
//   }
//
//   void _triggerHourlyPricing() {
//     final hourlyContractState = context.read<HourlyContractCubit>().state;
//     final List<String> selectedDayNames = selectedDates
//         .map((dateStr) {
//           final matchedDay = hourlyContractState.availableDaysWithDateList
//               .firstWhere(
//                 (element) => element.date == dateStr,
//                 orElse: () => AvailableDayWithDateModel(),
//               );
//           return matchedDay.dayName ?? '';
//         })
//         .where((name) => name.isNotEmpty)
//         .toList();
//
//     updatedRequestModel = updatedRequestModel.copyWith(
//       days: selectedDayNames.join(','),
//       promotionCode: couponController.text.trim().isNotEmpty
//           ? couponController.text.trim()
//           : null,
//     );
//
//     context.read<HourlyContractCubit>().getHourlyPricing(
//       stepId: widget.stepId,
//       requestModel: updatedRequestModel,
//     );
//   }
//
//   @override
//   void dispose() {
//     couponController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final int maxAllowedVisits = widget.requestModel.weeklyVisits ?? 1;
//
//     return BlocListener<DynamicStepsCubit, DynamicStepsState>(
//       listenWhen: (previous, current) =>
//           (previous.getStepStatus != current.getStepStatus) &&
//           ModalRoute.of(context)?.isCurrent == true,
//
//       listener: (context, state) {
//         if (state.getStepStatus == RequestStatus.error) {
//           setState(() => _isSubmittingPackage = false);
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(state.errorMessage ?? 'حدث خطأ ما'),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//
//         if (state.getStepStatus == RequestStatus.success &&
//             state.currentStepData != null) {
//           if (_isSubmittingPackage) {
//             setState(() {
//               _isSubmittingPackage = false;
//             });
//
//             final nextStepData = state.currentStepData!;
//             context.read<DynamicStepsCubit>().resetStatus();
//
//             context.read<DynamicStepsCubit>().executeStepAction(
//               controller: nextStepData.controller ?? '',
//               action: nextStepData.action ?? '',
//               httpMethod: nextStepData.httpMethod ?? 'Post',
//               queryParameters: {'stepId': nextStepData.stepId ?? widget.stepId},
//               body: null,
//             );
//           } else {
//             final finalRouteName = state.currentStepData!.name;
//
//             if (finalRouteName != null && finalRouteName.isNotEmpty) {
//               context.read<DynamicStepsCubit>().resetStatus();
//
//               Navigator.pushNamed(
//                 context,
//                 finalRouteName,
//                 arguments: {
//                   'serviceId': widget.serviceId,
//                   'stepData': state.currentStepData,
//                 },
//               );
//             }
//           }
//         }
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(
//             AppHourlyWords.contractInfoTitle.tr,
//             style: context.textTheme.titleLarge,
//           ),
//           centerTitle: true,
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//         ),
//         body: BlocConsumer<HourlyContractCubit, HourlyContractState>(
//           listenWhen: (prev, current) =>
//               prev.availableDaysWithDateList.isEmpty &&
//               current.availableDaysWithDateList.isNotEmpty,
//           listener: (context, state) {
//             if (selectedDates.isEmpty) {
//               _selectFirstDayDefault(
//                 state.availableDaysWithDateList.first.date ?? '',
//               );
//             }
//           },
//           builder: (context, state) {
//             final dynamicStepState = context.watch<DynamicStepsCubit>().state;
//             final bool isStepLoading =
//                 dynamicStepState.getStepStatus == RequestStatus.loading;
//
//             return SingleChildScrollView(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Column(
//                   spacing: context.heightPct(.025),
//                   children: [
//                     if (state.availableDaysWithDateList.isEmpty)
//                       Center(
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 40.0),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               const Icon(
//                                 Icons.event_busy,
//                                 size: 60,
//                                 color: Colors.grey,
//                               ),
//                               context.verticalSpace(16),
//                               const Text(
//                                 'نأسف، لا توجد أيام متاحة للحجز حالياً.',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     else ...[
//                       CouponSection(
//                         controller: couponController,
//                         promotionDescription: '',
//                         onApplyCoupon: () {
//                           if (selectedDates.length == maxAllowedVisits) {
//                             _triggerHourlyPricing();
//                           } else {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text(
//                                   'برجاء اختيار الأيام أولاً لتطبيق الكوبون',
//                                 ),
//                               ),
//                             );
//                           }
//                         },
//                       ),
//
//                       PreferredDaysSection(
//                         availableDays: state.availableDaysWithDateList,
//                         selectedDays: selectedDates,
//                         onDaySelected: (clickedDate) {
//                           if (clickedDate.isEmpty) return;
//
//                           setState(() {
//                             if (maxAllowedVisits == 1) {
//                               if (selectedDates.contains(clickedDate)) {
//                                 selectedDates.clear();
//                               } else {
//                                 selectedDates = [clickedDate];
//                               }
//                             } else {
//                               if (selectedDates.contains(clickedDate)) {
//                                 selectedDates.remove(clickedDate);
//                               } else {
//                                 if (selectedDates.length < maxAllowedVisits) {
//                                   selectedDates.add(clickedDate);
//                                 }
//                               }
//                             }
//                           });
//
//                           if (selectedDates.length == maxAllowedVisits) {
//                             _triggerHourlyPricing();
//                           } else {
//                             context.read<HourlyContractCubit>().clearHourlyPricing();
//                           }
//                         },
//                       ),
//                       _buildPackageCardSection(state),
//
//                       _buildFooterSection(state, maxAllowedVisits),
//                     ],
//                   ],
//                 ),
//               );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPackageCardSection(HourlyContractState state) {
//     if (selectedDates.length < (widget.requestModel.weeklyVisits ?? '1')) {
//       return const Center(
//         child: Text('برجاء تحديد الأيام المطلوبة بالكامل لعرض تفاصيل السعر'),
//       );
//     }
//
//     switch (state.hourlyPricingStatus) {
//       case RequestStatus.loading:
//         return const Center(
//           child: Padding(
//             padding: EdgeInsets.all(20.0),
//             child: CircularProgressIndicator.adaptive(),
//           ),
//         );
//       case RequestStatus.error:
//         return Center(
//           child: Text(
//             state.errorMessage ?? 'حدث خطأ ما',
//             style: const TextStyle(color: Colors.red),
//           ),
//         );
//       case RequestStatus.success:
//         final packages = state.hourlyPricing?.hourlyPackages ?? [];
//         if (packages.isEmpty) {
//           return const Center(
//             child: Text('عفواً، لا توجد باقات متاحة حالياً.'),
//           );
//         }
//
//         return ListView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: packages.length,
//           itemBuilder: (context, index) {
//             final package = packages[index];
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 12.0),
//               child: PackageCard(
//                 title: package.displayName ?? '',
//                 visitPrice: '${package.priceAfterTotalDiscount ?? 0}',
//                 currentPrice: '${package.finalPrice ?? 0}',
//                 oldPrice: '${package.packagePrice ?? 0}',
//                 onAddTap: () {},
//               ),
//             );
//           },
//         );
//       default:
//         return const SizedBox();
//     }
//   }
//   Widget _buildFooterSection(HourlyContractState state, int maxAllowedVisits) {
//     final isButtonEnabled =
//         selectedDates.length == maxAllowedVisits &&
//         state.hourlyPricingStatus == RequestStatus.success;
//
//     return Column(
//       children: [
//         Text(
//           AppHourlyWords.termsPrefix.tr,
//           style: context.textTheme.bodyMedium,
//         ),
//         GestureDetector(
//           onTap: () {},
//           child: Text(
//             AppHourlyWords.termsLink.tr,
//             style: context.textTheme.labelLarge?.copyWith(
//               fontWeight: FontWeight.bold,
//               color: context.colors.secondary,
//               decoration: TextDecoration.underline,
//             ),
//           ),
//         ),
//         context.verticalSpace(20),
//         Row(
//           spacing: 12,
//           children: [
//             Expanded(
//               child:
//               CustomButton(
//                 text: AppHourlyWords.completeContract.tr,
//                 color: isButtonEnabled
//                     ? context.colors.primary
//                     : context.colors.tertiary.withOpacity(.4),
//                 onPressed: isButtonEnabled
//                     ? () {
//                   final dynamicStepState = context.read<DynamicStepsCubit>().state;
//                   final hourlyContractState = context.read<HourlyContractCubit>().state;
//                   final stepData = dynamicStepState.currentStepData;
//
//                   final selectedPackage = hourlyContractState.hourlyPricing?.hourlyPackages.firstOrNull;
//
//                   if (stepData != null && selectedPackage != null) {
//                     setState(() {
//                       _isSubmittingPackage = true;
//                     });
//
//                     final finalPayload = updatedRequestModel.copyWith(
//                       selectedHourlyPricingId: selectedPackage.selectedHourlyPricingId,
//                     );
//
//                     context.read<DynamicStepsCubit>().executeStepAction(
//                       controller: stepData.controller ?? '',
//                       action: stepData.action ?? '',
//                       httpMethod: stepData.httpMethod ?? 'Post',
//                       queryParameters: {'stepId': widget.stepId},
//                       body: finalPayload.toSelectPackageJson(),
//                     );
//                   } else {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text('برجاء الانتظار حتى تحميل بيانات الخطوة والباقة'),
//                       ),
//                     );
//                   }
//                 }
//                     : () {},
//               ),
//             ),
//             Expanded(
//               child: CustomButton(
//                 text: AppHourlyWords.viewVisits.tr,
//                 // isOutlined: true,
//                 // textColor: context.colors.onSurface,
//                 onPressed: () {},
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }
