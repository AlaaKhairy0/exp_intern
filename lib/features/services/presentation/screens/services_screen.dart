import 'dart:convert';

import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/core/utility/all_app_words.dart';
import 'package:exp_intern_app/features/dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart';
import 'package:exp_intern_app/features/dynamic_steps/presentation/cubit/dynamic_steps_state.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/data/hourly_global_data.dart';
import 'package:exp_intern_app/features/services/presentation/cubit/services_cubit.dart';
import 'package:exp_intern_app/features/services/presentation/cubit/services_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart' hide ContextExtensionss;

import '../../../../core/components/alert/custom_alert_dialog.dart';
import '../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../core/models/FirstStepObjParameter.dart';
import '../../../../core/utility/app_theme.dart';
import '../../../../core/utility/enums.dart';
import '../../../../core/utility/request_status_enum.dart';
import '../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../home/presentation/widgets/service_card.dart';

class ServicesScreen extends StatefulWidget {
  final String serviceType;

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
    hourlyGlobalData.serviceId = _selectedServiceId;
    final cubit = context.read<DynamicStepCubit>();

    cubit.serviceType = ServiceType.hourlyServiceType;

    cubit.getFirstStep(
      serviceType: ServiceType.hourlyServiceType,
      object: json.encode(FirstStepObjParameter(serviceId: _selectedServiceId , fromOffer: false).toJson()),

    );
  }

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(
              AppHourlyWords.availableServicesTitle.tr,
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),
          body: BlocBuilder<ServicesCubit, ServicesState>(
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
                            AppHourlyWords.noServicesAvailable.tr,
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
        ),
        Loader(loading: dynamicStepCubit.loading),

      ],
    );
  }
}