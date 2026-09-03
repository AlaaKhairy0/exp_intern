import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Indiv_employee_item.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/employees/components/emoployees_Filter_dialog_contetnt.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/employees/components/employee_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/components/alert/custom_alert_child.dart';
import '../../../../../../core/components/button/button.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import 'components/employee_card.dart';
import 'employees_data.dart';

class IndiviEmployeesScreen extends StatefulWidget {
  const IndiviEmployeesScreen({super.key});

  @override
  State<IndiviEmployeesScreen> createState() => _IndiviEmployeesScreenState();
}

class _IndiviEmployeesScreenState extends State<IndiviEmployeesScreen> {
  final EmployeesData employeesData = EmployeesData();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    employeesData.initData();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        employeesData.loadMore) {
      employeesData.initData();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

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
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'اختر العاملة التي تناسبك',
                        style: context.textTheme.bodyLarge,
                      ),
                      SizedBox(
                        height: 40,
                        child: CustomButton(
                          text: 'بحث متقدم',
                          width: 136,
                          onPressed: () {
                            customAlertChild(
                              context: context,
                              child: EmployeeFilterDialogContent(
                                employeesData: employeesData,
                                onApply: () {},
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  BlocBuilder<
                    GenericCubit<EmployeeItem>,
                    GenericState<EmployeeItem>
                  >(
                    bloc: employeesData.availableEmployeesCubit,
                    builder: (context, state) {
                      if (state is GenericUpdate) {
                        final employeesList = state.data?.model ?? [];

                        if (employeesList.isEmpty) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('لا توجد عاملات متاحة حالياً'),
                            ),
                          );
                        }

                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount:
                              employeesList.length +
                              (employeesData.loadMore ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index < employeesList.length) {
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
                            } else {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: context.colors.primary,
                                    strokeWidth: 2.5,
                                  ),
                                ),
                              );
                            }
                          },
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
        Loader(loading: employeesData.loading),
        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }
}
