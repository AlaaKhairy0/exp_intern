import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/widgets/custom_button.dart';
import 'package:exp_intern_app/core/widgets/loader_custom.dart';
import 'package:exp_intern_app/features/payment/data/models/payment_model.dart';
import 'package:exp_intern_app/features/payment/presentation/payment_data.dart';
import 'package:exp_intern_app/features/payment/presentation/widgets/payment_methods_selector.dart';
import 'package:exp_intern_app/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentScreen extends StatefulWidget {
  final String requestId;

  const PaymentScreen({super.key, required this.requestId});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final PaymentData paymentData = PaymentData();
  int? _selectedPaymentIndex;

  @override
  void initState() {
    super.initState();
    paymentData.initData(widget.requestId);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(title: const Text('طريقة الدفع'), centerTitle: true),
          body: SafeArea(
            child:
                BlocBuilder<
                  GenericCubit<PaymentModel>,
                  GenericState<PaymentModel>
                >(
                  bloc: paymentData.shopperResultCubit,
                  builder: (context, shopperState) {
                    final shopperData = shopperState.data;

                    if (shopperData == null) {
                      return const SizedBox.shrink();
                    }

                    final paymentMethods = shopperData.paymentMethods;
                    final String requestNumber =
                        shopperData.paymentCredentials?.sequenceNumber ?? '';
                    final amount =
                        shopperData.paymentCredentials?.finalPrice
                            ?.toString() ??
                        '0';
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24.0,
                        vertical: 16.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Spacer(),
                          if (requestNumber.isNotEmpty) ...[
                            Text(
                              '${LocaleKeys.hourly_service_contractNumberLabel.tr()} $requestNumber',
                              textAlign: TextAlign.center,
                              style: context.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: context.colors.onSurface,
                              ),
                            ),
                            context.verticalSpace(16),
                          ],
                          Text(
                            'إجمالي المبلغ المراد دفعه',
                            textAlign: TextAlign.center,
                            style: context.textTheme.titleMedium?.copyWith(
                              color: context.colors.onSurface.withOpacity(0.6),
                            ),
                          ),
                          context.verticalSpace(8),
                          Text(
                            '$amount ريال',
                            textAlign: TextAlign.center,
                            style: context.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: context.colors.primary,
                            ),
                          ),
                          context.verticalSpace(32),
                          Text(
                            'اختر طريقة الدفع المناسبة:',
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          context.verticalSpace(16),
                          if (paymentMethods.isNotEmpty)
                            Expanded(
                              child: SingleChildScrollView(
                                child: PaymentMethodsSelector(
                                  paymentMethods: paymentMethods,
                                  selectedIndex: _selectedPaymentIndex ?? -1,
                                  onMethodSelected: (index) {
                                    setState(() {
                                      _selectedPaymentIndex = index;
                                    });
                                    paymentData.brandSelectionCubit.update(
                                      data: true,
                                    );
                                  },
                                ),
                              ),
                            )
                          else
                            const Expanded(
                              child: Center(
                                child: Text('لا تتوفر وسائل دفع حالياً'),
                              ),
                            ),
                          context.verticalSpace(16),

                          BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
                            bloc: paymentData.brandSelectionCubit,
                            builder: (context, state)  {
                              return CustomButton(
                              text: LocaleKeys.hourly_service_payToActivate.tr(
                                args: [amount],
                              ),
                              backgroundColor:
                                  (paymentData.brandSelectionCubit.state.data!)
                                  ? context.colors.primary
                                  : context.colors.primary.withOpacity(.4),
                              onPressed:
                                  (paymentData.brandSelectionCubit.state.data!)
                                  ? () {
                                      final selectedMethod =
                                          paymentMethods[_selectedPaymentIndex!];
                                      paymentData.getCheckOutId(
                                        requestId: widget.requestId,
                                        cardBrand: selectedMethod.brandName!,
                                      );
                                    }
                                  : () {
                                
                                  },
                            );},
                          ),
                          Spacer(),
                        ],
                      ),
                    );
                  },
                ),
          ),
        ),
        Loader(loading: paymentData.loading),
      ],
    );
  }
}
