import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/core/routes/routes.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/indiviual_sucess_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart' hide ContextExtensionss;

import '../../../../../../core/components/button/button.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../../core/utility/all_app_words.dart';
import 'contract_success_data.dart';

class IndividualContractSuccessScreen extends StatefulWidget {
  const IndividualContractSuccessScreen({super.key});

  @override
  State<IndividualContractSuccessScreen> createState() =>
      _IndividualContractSuccessScreenState();
}

class _IndividualContractSuccessScreenState
    extends State<IndividualContractSuccessScreen> {
  final ContractSuccessData _contractSuccessData = ContractSuccessData();

  @override
  void initState() {
    super.initState();
    _contractSuccessData.initData();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(
              AppHourlyWords.contractSuccessTitle.tr,
              style: context.textTheme.titleLarge,
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            child:
                BlocBuilder<
                  GenericCubit<IndividualSuccessModel>,
                  GenericState<IndividualSuccessModel>
                >(
                  bloc: _contractSuccessData.contractSuccessCubit,
                  builder: (context, contractState) {
                    final data = contractState.data;

                    if (data == null) {
                      return const SizedBox.shrink();
                    }

                    final String requestNumber = data.requestNumber ?? '';
                    final String contractFinalPrice =
                        data.contractFinalPrice?.toString() ?? '0';
                    final String note = data.paymentNote ?? '';

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24.0,
                        vertical: 16.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: Icon(
                              Icons.check_circle_outline_rounded,
                              size: context.widthPct(.3),
                              color: context.colors.primary,
                            ),
                          ),
                          context.verticalSpace(32),

                          Text(
                            AppHourlyWords.contractRegisteredSuccess.tr,
                            textAlign: TextAlign.center,
                            style: context.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          context.verticalSpace(12),

                          if (requestNumber.isNotEmpty) ...[
                            Text(
                              '${AppHourlyWords.contractNumberLabel.tr} $requestNumber',
                              textAlign: TextAlign.center,
                              style: context.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: context.colors.onSurface.withOpacity(
                                  0.6,
                                ),
                              ),
                            ),
                            context.verticalSpace(8),
                          ],

                          Text(
                            '${AppHourlyWords.contractValueLabel.tr} $contractFinalPrice',
                            textAlign: TextAlign.center,
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: context.colors.primary,
                            ),
                          ),

                          const Spacer(),

                          CustomButton(
                            // isOutlined: true,
                            text:'${AppHourlyWords.payToActivate.tr} $contractFinalPrice',
                            onPressed: data.allowToPay!
                                ? () {
                                    goToScreen(
                                      screenNames: ScreenNames.payment,
                                      arguments: data.requestId,
                                    );
                                  }
                                : () {},
                          ),
                          context.verticalSpace(12),
                          CustomButton(
                            text: AppHourlyWords.backToHome.tr,
                            onPressed: () {
                              goToWithRemoveRoute(
                                screenNames: ScreenNames.main,
                              );
                            },
                          ),
                          context.verticalSpace(24),

                          if (note.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: context.colors.error.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                note,
                                textAlign: TextAlign.center,
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: context.colors.error,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          const Spacer(),
                        ],
                      ),
                    );
                  },
                ),
          ),
        ),
        Loader(loading: _contractSuccessData.loading),
      ],
    );
  }
}
