import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/base/request_status_enum.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/widgets/custom_button.dart';
import 'package:exp_intern_app/features/dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/routes_manager.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../cubit/hourly_contract_cubit.dart';
import '../cubit/hourly_contract_states.dart';

class HourlyContractSuccessScreen extends StatefulWidget {
  const HourlyContractSuccessScreen({super.key});

  @override
  State<HourlyContractSuccessScreen> createState() =>
      _HourlyContractSuccessScreenState();
}

class _HourlyContractSuccessScreenState
    extends State<HourlyContractSuccessScreen> {
  @override
  void initState() {
    super.initState();
    final dynamicStepState = context.read<DynamicStepsCubit>().state;
    final stepId = dynamicStepState.currentStepData?.stepId ?? '';

    context.read<HourlyContractCubit>().getHourlyContractSuccess(
      stepId: stepId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocaleKeys.hourly_service_contractSuccessTitle.tr(),
          style: context.textTheme.titleLarge,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: BlocBuilder<HourlyContractCubit, HourlyContractState>(
          builder: (context, state) {
            if (state.hourlyContractSuccessStatus == RequestStatus.loading) {
              return const Center(child: CircularProgressIndicator.adaptive());
            }

            if (state.hourlyContractSuccessStatus == RequestStatus.error) {
              return Center(
                child: Text(
                  state.errorMessage ?? 'حدث خطأ أثناء تحميل بيانات العقد',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.error,
                  ),
                ),
              );
            }

            final successData = state.hourlyContractSuccess;
            if (successData == null) return const SizedBox.shrink();

            final String contractNumber = successData.contractNo ?? '';
            final String contractValue = successData.finalPrice ?? '0';
            final String note =
                successData.paymentNote ?? 'عملية إلغاء العقد تتم بشكل تلقائي.';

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
                    LocaleKeys.hourly_service_contractRegisteredSuccess.tr(),
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  context.verticalSpace(12),

                  Text(
                    '${LocaleKeys.hourly_service_contractNumberLabel.tr()} $contractNumber',
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.colors.onSurface.withOpacity(0.5),
                    ),
                  ),
                  context.verticalSpace(8),

                  Text(
                    LocaleKeys.hourly_service_contractValueLabel.tr(
                      args: [contractValue],
                    ),
                    textAlign: TextAlign.center,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.colors.onSurface,
                    ),
                  ),

                  const Spacer(),

                  CustomButton(
                    text: LocaleKeys.hourly_service_payToActivate.tr(
                      args: [contractValue],
                    ),
                    onPressed: (successData.canPay ?? true) ? () {} : () {},
                  ),
                  context.verticalSpace(12),

                  CustomButton(
                    text: LocaleKeys.hourly_service_backToHome.tr(),
                    isOutlined: true,
                    textColor: context.colors.primary,
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        RoutesManager.main,
                        (route) => false,
                      );
                    },
                  ),
                  context.verticalSpace(24),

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
    );
  }
}
