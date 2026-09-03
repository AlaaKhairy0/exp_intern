import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Indiv_employee_item.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/employees/components/employee_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/components/alert/custom_alert_child.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../data/models/indiv_employee_filtter.dart';
import '../employees/components/employee_card.dart';
import 'filtered_employees_data.dart';

class FilteredEmployeesScreen extends StatefulWidget {
  final IndivEmployeeFilter filter;
  const FilteredEmployeesScreen({super.key,required this.filter});

  @override
  State<FilteredEmployeesScreen> createState() => _FilteredEmployeesScreenState();
}

class _FilteredEmployeesScreenState extends State<FilteredEmployeesScreen> {
  final FilteredEmployeesData filteredEmployeesData = FilteredEmployeesData();

  @override
  void initState() {
    super.initState();
    filteredEmployeesData.initData(widget.filter);  }

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(
              'اختيار العاملة',
              style: context.textTheme.titleLarge,
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  BlocBuilder<
                      GenericCubit<EmployeeItem>,
                      GenericState<EmployeeItem>
                  >(
                    bloc: filteredEmployeesData.filteredEmployeesCubit,
                    builder: (context, state) {
                      if (state is GenericUpdate) {
                        final employeesList = state.data?.model ?? [];

                        if (employeesList.isEmpty) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 32.0),
                              child: Text('لا توجد عاملات مطابقة لشروط البحث'),
                            ),
                          );
                        }

                        return Column(
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: employeesList.length,
                              itemBuilder: (context, index) {
                                final employee = employeesList[index];
                                return EmployeeCard(
                                  employee: employee,
                                  onTap: () {
                                    customAlertChild(
                                      context: context,
                                      child: EmployeeDetailsDialogContent(
                                        employee: employee,
                                      ),
                                    );
                                  },
                                );
                              },
                            ),

                            if (filteredEmployeesData.loadMore)
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 16.0),
                                child: Center(
                                  child: InkWell(
                                    onTap: () {
                                      filteredEmployeesData.initData(widget.filter);
                                    },
                                    borderRadius: BorderRadius.circular(8),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0,
                                        vertical: 8.0,
                                      ),
                                      child: Text(
                                        'عرض المزيد من العاملات',
                                        style: context.textTheme.bodyMedium?.copyWith(
                                          color: context.colors.primary,
                                          fontWeight: FontWeight.bold,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        Loader(loading: filteredEmployeesData.loading),
        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }
}