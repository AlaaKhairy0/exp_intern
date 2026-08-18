import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/base/request_status_enum.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../dynamic_steps/data/models/dynamic_step_model.dart';
import '../../../dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart';
import '../../../dynamic_steps/presentation/cubit/dynamic_steps_state.dart';
import '../../data/models/address_details_model.dart';
import '../cubit/address_cubit.dart';
import '../cubit/address_state.dart';
import '../widgets/address_card.dart';
import '../../../../core/widgets/loading_overlay.dart';

class SavedAddressesScreen extends StatefulWidget {
  final String? serviceId;
  final DynamicStepModel currentStepData;

  const SavedAddressesScreen({
    super.key,
    this.serviceId,
    required this.currentStepData,
  });

  @override
  State<SavedAddressesScreen> createState() => _SavedAddressesScreenState();
}

class _SavedAddressesScreenState extends State<SavedAddressesScreen> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<DynamicStepsCubit>().resetStatus();
    context.read<AddressCubit>().getSavedAddresses(serviceId: widget.serviceId);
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
              content: Text(
                state.errorMessage ?? 'حدث خطأ أثناء الانتقال للخطوة التالية',
              ),
              backgroundColor: AppColors.error,
            ),
          );
        }

        if (state.getStepStatus == RequestStatus.success) {
          if (state.currentStepData?.name != null) {
            context.read<DynamicStepsCubit>().resetStatus();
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
      child: BlocBuilder<DynamicStepsCubit, DynamicStepsState>(
        buildWhen: (previous, current) => previous.getStepStatus != current.getStepStatus,
        builder: (context, dynamicStepState) {
          final isStepLoading = dynamicStepState.getStepStatus == RequestStatus.loading;

          return LoadingOverlay(
            isLoading: isStepLoading,
            child: Scaffold(
              appBar: AppBar(
                title: Text(
                  LocaleKeys.address_chooseAddress.tr(),
                  style: context.textTheme.titleLarge,
                ),
              ),
              floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
              floatingActionButton: FloatingActionButton(
                onPressed: () {},
                child: Icon(
                  Icons.add_rounded,
                  color: context.colors.onPrimary,
                  size: 32,
                ),
              ),
              body: SafeArea(
                child: BlocBuilder<AddressCubit, AddressState>(
                  builder: (context, state) {
                    if (state is AddressLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is AddressError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: AppColors.error,
                          ),
                        ),
                      );
                    }

                    if (state is GetSavedAddressesSuccess) {
                      final List<AddressDetailModel> allAddresses = [];

                      if (state.savedAddresses.mainLocations != null) {
                        allAddresses.add(state.savedAddresses.mainLocations!);
                      }
                      if (state.savedAddresses.subLocation != null) {
                        allAddresses.addAll(state.savedAddresses.subLocation!);
                      }
                      if (allAddresses.isEmpty) {
                        return const Center(
                          child: Text('لا توجد عناوين محفوظة حالياً'),
                        );
                      }

                      return SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 8,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              LocaleKeys.address_chooseFromPreviousAddresses.tr(),
                              style: context.textTheme.titleMedium,
                            ),
                            context.verticalSpace(20),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: allAddresses.length,
                              itemBuilder: (context, index) {
                                final addressItem = allAddresses[index];

                                return AddressCard(
                                  address: addressItem.displayValue ?? '',
                                  isSelected: selectedIndex == index,
                                  availabilityMessage: addressItem.availabilityMessage,
                                  isAvailable: addressItem.availableForHourly ?? true,
                                  onTap: () {
                                    if (isStepLoading) return;

                                    setState(() {
                                      selectedIndex = index;
                                    });

                                    context.read<DynamicStepsCubit>().executeStepAction(
                                      controller: widget.currentStepData.controller ?? '',
                                      action: widget.currentStepData.action ?? '',
                                      httpMethod: widget.currentStepData.httpMethod ?? 'Post',
                                      queryParameters: {
                                        'selectedLocationId': addressItem.id,
                                        'hourlyServiceId': widget.serviceId,
                                        'stepId': widget.currentStepData.stepId,
                                      },
                                    );
                                  },
                                );
                              },
                            ),
                            context.verticalSpace(80),
                          ],
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}