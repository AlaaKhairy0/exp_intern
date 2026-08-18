import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/theme/app_colors.dart';
import 'package:exp_intern_app/core/base/request_status_enum.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/features/dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart';
import 'package:exp_intern_app/features/dynamic_steps/presentation/cubit/dynamic_steps_state.dart';
import 'package:exp_intern_app/features/services/presentation/cubit/services_cubit.dart';
import 'package:exp_intern_app/features/services/presentation/cubit/services_state.dart';
import 'package:exp_intern_app/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/custom_alert_dialog.dart';
import '../../../../core/widgets/loading_overlay.dart';
import '../../../home/presentation/widgets/service_card.dart';

class ServicesScreen extends StatefulWidget {
  final int serviceType;

  const ServicesScreen({super.key, required this.serviceType});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  String? _selectedServiceId;

  @override
  void initState() {
    super.initState();
    context.read<DynamicStepsCubit>().resetStatus();
    context.read<ServicesCubit>().getServicesForService(
      serviceType: widget.serviceType,
    );
  }

  void _proceedToNextStep() {
    context.read<DynamicStepsCubit>().getFirstStep(
      serviceType: widget.serviceType,
      serviceId: _selectedServiceId ?? '',
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DynamicStepsCubit, DynamicStepsState>(
      listenWhen: (previous, current) =>
      previous.getStepStatus != current.getStepStatus &&
          current.getStepStatus != RequestStatus.loading &&
          ModalRoute.of(context)?.isCurrent == true,
      listener: (context, state) {
        if (state.getStepStatus == RequestStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'حدث خطأ ما'),
              backgroundColor: AppColors.error,
            ),
          );
        }

        if (state.getStepStatus == RequestStatus.success) {
          context.read<DynamicStepsCubit>().resetStatus();
          final String? routeName = state.currentStepData?.name;

          if (routeName != null && routeName.isNotEmpty) {
            Navigator.pushNamed(
              context,
              routeName,
              arguments: {
                'serviceId': _selectedServiceId,
                'stepData': state.currentStepData,
              },
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('الخطوة التالية غير محددة من السيرفر'),
              ),
            );
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            LocaleKeys.hourly_service_availableServicesTitle.tr(),
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<DynamicStepsCubit, DynamicStepsState>(
          builder: (context, dynamicStepState) {
            final isStepLoading =
                dynamicStepState.getStepStatus == RequestStatus.loading;

            return LoadingOverlay(
              isLoading: isStepLoading,
              child: BlocBuilder<ServicesCubit, ServicesState>(
                builder: (context, state) {
                  if (state is ServicesLoading) {
                    return const Center(
                      child: CircularProgressIndicator.adaptive(),
                    );
                  }

                  if (state is ServicesError) {
                    return Center(
                      child: Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colors.error,
                        ),
                      ),
                    );
                  }

                  if (state is ServicesSuccess) {
                    final services = state.data;

                    if (services.isEmpty) {
                      return Center(
                        child: Text(
                          LocaleKeys.hourly_service_noServicesAvailable.tr(),
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colors.onSurface.withOpacity(.5),
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: services.length,
                      itemBuilder: (context, index) {
                        final service = services[index];

                        return ServiceCard(
                          title: service.name ?? '',
                          description: service.description ?? '',
                          iconUrl: service.iconUrl ?? '',
                          onTap: () {
                            if (isStepLoading) return;

                            _selectedServiceId = service.id;
                            if (service.serviceNote != null &&
                                service.serviceNote!.trim().isNotEmpty) {
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (context) => CustomAlertDialog(
                                  note: service.serviceNote!,
                                  onConfirm: () {
                                    _proceedToNextStep();
                                  },
                                ),
                              );
                            } else {
                              _proceedToNextStep();
                            }
                          },
                        );
                      },
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            );
          },
        ),
      ),
    );
  }
}