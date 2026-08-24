import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/saved_addresses/saved_addresses_data.dart';
import 'package:exp_intern_app/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart' hide ContextExtensionss , Trans;
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../core/widgets/loader_custom.dart';
import '../../../../../address/data/models/address_details_model.dart';
import '../../../../../address/presentation/cubit/address_cubit.dart';
import '../../../../../address/presentation/cubit/address_state.dart';
import '../../../../../address/presentation/widgets/address_card.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';

class SavedAddressesScreen2 extends StatefulWidget {
  final String? serviceId;

  const SavedAddressesScreen2({super.key, this.serviceId});

  @override
  State<SavedAddressesScreen2> createState() => _SavedAddressesScreen2State();
}

class _SavedAddressesScreen2State extends State<SavedAddressesScreen2> {
  final SavedAddressesData _savedAddressesData = SavedAddressesData();
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _savedAddressesData.initData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(
              LocaleKeys.address_chooseAddress.tr(),
              style: context.textTheme.titleLarge,
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              BlocProvider.of<DynamicStepCubit>(
                  Get.context!,
                  listen: false)

                  .getAlternativeStep(
                  actionName: BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm!.name,
                  serviceType: BlocProvider.of<
                      DynamicStepCubit>(
                      Get.context!,
                      listen: false)
                      .serviceType);
            },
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
                              availabilityMessage:
                                  addressItem.availabilityMessage,
                              isAvailable:
                                  addressItem.availableForHourly ?? true,
                              onTap: () {
                                if (addressItem.availabilityMessage != null) {
                                  return;
                                }
                                setState(() {
                                  selectedIndex = index;
                                });
                                dynamicStepCubit.savedAddressLocation(
                                  selectedLocationId: addressItem.id,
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

        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }
}
