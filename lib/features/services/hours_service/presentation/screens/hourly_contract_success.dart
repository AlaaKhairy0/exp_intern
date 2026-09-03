// import 'package:exp_intern_app/core/helper/build_context_extension.dart';
// import 'package:exp_intern_app/core/routes/routes.dart';
// import 'package:exp_intern_app/features/dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart';
// import 'package:exp_intern_app/features/payment/presentation/cubit/payment_cubit.dart';
// import 'package:exp_intern_app/features/payment/presentation/cubit/payment_states.dart';
// import 'package:exp_intern_app/features/payment/presentation/widgets/payment_methods_selector.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:get/get.dart' hide ContextExtensionss;
// import '../../../../../core/components/button/button.dart';
// import '../../../../../core/in_app_payment/in_app_payment_const.dart';
// import '../../../../../core/utility/all_app_words.dart';
// import '../../../../../core/utility/request_status_enum.dart';
// import '../cubit/hourly_contract_cubit.dart';
// import '../cubit/hourly_contract_states.dart';
// import 'package:flutter_hyperpay/flutter_hyperpay.dart';
//
// class HourlyContractSuccessScreen extends StatefulWidget {
//   const HourlyContractSuccessScreen({super.key});
//
//   @override
//   State<HourlyContractSuccessScreen> createState() =>
//       _HourlyContractSuccessScreenState();
// }
//
// class _HourlyContractSuccessScreenState
//     extends State<HourlyContractSuccessScreen> {
//   int? _selectedPaymentIndex;
//
//   @override
//   void initState() {
//     super.initState();
//     final dynamicStepState = context.read<DynamicStepsCubit>().state;
//     final stepId = dynamicStepState.currentStepData?.stepId ?? '';
//
//     context.read<HourlyContractCubit>().getHourlyContractSuccess(
//       stepId: stepId,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           AppHourlyWords.contractSuccessTitle.tr,
//           style: context.textTheme.titleLarge,
//         ),
//         centerTitle: true,
//       ),
//       body: MultiBlocListener(
//         listeners: [
//           BlocListener<HourlyContractCubit, HourlyContractState>(
//             listenWhen: (previous, current) =>
//                 previous.hourlyContractSuccessStatus !=
//                     current.hourlyContractSuccessStatus &&
//                 current.hourlyContractSuccessStatus == RequestStatus.success,
//             listener: (context, state) {
//               final successData = state.hourlyContractSuccess;
//               if (successData != null && (successData.canPay ?? false)) {
//                 context.read<PaymentCubit>().getShopperResult(
//                   id: successData.id ?? '',
//                   type: PaymentType.HourlyContract,
//                 );
//               }
//             },
//           ),
//
//           BlocListener<PaymentCubit, PaymentState>(
//             listenWhen: (previous, current) =>
//                 previous.checkOutIdStatus != current.checkOutIdStatus,
//             listener: (context, paymentState) async {
//               if (paymentState.checkOutIdStatus == RequestStatus.success) {
//                 await context.read<PaymentCubit>().flutterHyperpay.readyUICards(
//                   readyUI: ReadyUI(
//                     brandName: paymentState
//                         .shopperResult!
//                         .paymentMethods[_selectedPaymentIndex!]
//                         .brandName,
//                     checkoutid: paymentState.checkOutId!,
//                     setStorePaymentDetailsMode: true,
//                   ),
//                 );
//               }
//               if (paymentState.checkOutIdStatus == RequestStatus.error) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text(
//                       paymentState.errorMessage ?? 'فشلت عملية تهيئة الدفع',
//                     ),
//                     backgroundColor: context.colors.error,
//                   ),
//                 );
//               }
//             },
//           ),
//         ],
//         child: SafeArea(
//           child: BlocBuilder<HourlyContractCubit, HourlyContractState>(
//             builder: (context, contractState) {
//               if (contractState.hourlyContractSuccessStatus ==
//                   RequestStatus.loading) {
//                 return const Center(
//                   child: CircularProgressIndicator.adaptive(),
//                 );
//               }
//
//               if (contractState.hourlyContractSuccessStatus ==
//                   RequestStatus.error) {
//                 return Center(
//                   child: Text(
//                     contractState.errorMessage ??
//                         'حدث خطأ أثناء تحميل بيانات العقد',
//                     style: context.textTheme.bodyMedium?.copyWith(
//                       color: context.colors.error,
//                     ),
//                   ),
//                 );
//               }
//
//               final successData = contractState.hourlyContractSuccess;
//               if (successData == null) return const SizedBox.shrink();
//
//               return BlocBuilder<PaymentCubit, PaymentState>(
//                 builder: (context, paymentState) {
//                   final shopperData =
//                       paymentState.shopperResult?.paymentCredentials;
//
//                   final String contractNumber =
//                       shopperData?.sequenceNumber ??
//                       successData.contractNo ??
//                       '';
//
//                   final String contractValue = shopperData?.finalPrice != null
//                       ? shopperData!.finalPrice.toString()
//                       : (successData.finalPrice ?? '0');
//
//                   final String note = successData.paymentNote ?? '';
//
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 24.0,
//                       vertical: 16.0,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         Center(
//                           child: Icon(
//                             Icons.check_circle_outline_rounded,
//                             size: context.widthPct(.3),
//                             color: context.colors.primary,
//                           ),
//                         ),
//                         context.verticalSpace(32),
//
//                         Text(
//                           AppHourlyWords.contractRegisteredSuccess.tr,
//                           textAlign: TextAlign.center,
//                           style: context.textTheme.titleLarge?.copyWith(
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         context.verticalSpace(12),
//
//                         Text(
//                           '${AppHourlyWords.contractNumberLabel.tr} $contractNumber',
//                           textAlign: TextAlign.center,
//                           style: context.textTheme.bodyMedium?.copyWith(
//                             fontWeight: FontWeight.w600,
//                             color: context.colors.onSurface.withOpacity(0.5),
//                           ),
//                         ),
//                         context.verticalSpace(8),
//
//                         Text(
//                           '${AppHourlyWords.contractValueLabel.tr} $contractValue',
//                           textAlign: TextAlign.center,
//                           style: context.textTheme.titleMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             color: context.colors.onSurface,
//                           ),
//                         ),
//
//                         const Spacer(),
//
//                         if (paymentState.shopperResultStatus ==
//                                 RequestStatus.success &&
//                             paymentState.shopperResult != null &&
//                             paymentState
//                                 .shopperResult!
//                                 .paymentMethods
//                                 .isNotEmpty)
//                           Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             child: PaymentMethodsSelector(
//                               paymentMethods:
//                                   paymentState.shopperResult!.paymentMethods,
//                               selectedIndex: _selectedPaymentIndex ?? -1,
//                               onMethodSelected: (index) {
//                                 setState(() {
//                                   _selectedPaymentIndex = index;
//                                 });
//                               },
//                             ),
//                           ),
//                         paymentState.checkOutIdStatus == RequestStatus.loading
//                             ? Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Center(
//                                   child: CircularProgressIndicator(),
//                                 ),
//                               )
//                             : CustomButton(
//                                 text:
//                                     '${AppHourlyWords.payToActivate.tr} $contractValue',
//                                 onPressed:
//                                     ((successData.canPay ?? false) &&
//                                         _selectedPaymentIndex != null &&
//                                         _selectedPaymentIndex != -1)
//                                     ? () {
//                                         final selectedMethod = paymentState
//                                             .shopperResult!
//                                             .paymentMethods[_selectedPaymentIndex!]
//                                             .brandName;
//                                         context
//                                             .read<PaymentCubit>()
//                                             .getCheckOutId(
//                                               id: successData.id ?? '',
//                                               type: PaymentType.HourlyContract,
//                                               cardBrand: selectedMethod ?? '',
//                                             );
//                                       }
//                                     : () {},
//                               ),
//                         context.verticalSpace(12),
//
//                         CustomButton(
//                           text: AppHourlyWords.backToHome.tr,
//                           // isOutlined: true,
//                           // textColor: context.colors.primary,
//                           onPressed: () {
//                             goToWithRemoveRoute(screenNames: ScreenNames.main);
//                           },
//                         ),
//                         context.verticalSpace(24),
//
//                         Container(
//                           padding: const EdgeInsets.all(12),
//                           decoration: BoxDecoration(
//                             color: context.colors.error.withOpacity(0.05),
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Text(
//                             note,
//                             textAlign: TextAlign.center,
//                             style: context.textTheme.bodySmall?.copyWith(
//                               color: context.colors.error,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         const Spacer(),
//                       ],
//                     ),
//                   );
//                 },
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
