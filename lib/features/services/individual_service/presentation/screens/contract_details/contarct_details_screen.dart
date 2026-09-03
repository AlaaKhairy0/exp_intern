import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Individual_package_details.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/data/indiv_global_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/components/button/button.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../employees/components/employee_card.dart';
import 'components/contarct_details_card.dart';
import 'contract_details_data.dart';

class ContractDetailsScreen extends StatefulWidget {
  const ContractDetailsScreen({super.key});

  @override
  State<ContractDetailsScreen> createState() => _ContractDetailsScreenState();
}

class _ContractDetailsScreenState extends State<ContractDetailsScreen> {
  final ContractDetailsData contractDetailsData = ContractDetailsData();

  @override
  void initState() {
    super.initState();
    contractDetailsData.initData();
  }

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text('تفاصيل التعاقد', style: context.textTheme.titleLarge),
            centerTitle: true,
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12.0,
                    ),
                    physics: const BouncingScrollPhysics(),
                    child:
                        BlocBuilder<
                          GenericCubit<IndivPackageDetails>,
                          GenericState<IndivPackageDetails>
                        >(
                          bloc: contractDetailsData.contractDetailsCubit,
                          builder: (context, state) {
                            if (state is GenericUpdate) {
                              final contractDetails = state.data;
                              final employee = contractDetails?.employeeDetails;

                              return Column(
                                children: [
                                  if (employee != null)
                                    EmployeeCard(
                                      employee: indivGlobalData.employeeInfo!,
                                      onTap: () {},
                                    ),

                                  const SizedBox(height: 8),

                                  ContractDetailsCard(details: contractDetails,jsonPackageProperties: contractDetails?.parsedPackageProperties,),
                                ],
                              );
                            }

                            return const SizedBox.shrink();
                          },
                        ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: 'السابق',
                          // isOutlined: true,
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomButton(
                          text: 'التالي',
                          onPressed: () {
                            dynamicStepCubit.contractDetailsPost();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Loader(loading: contractDetailsData.loading),
        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }
}
