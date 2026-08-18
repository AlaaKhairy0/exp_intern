import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import '../../../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../../../core/widgets/custom_alert_message.dart';
import '../../../../../../../../core/widgets/custom_button.dart';
import '../../../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../../../../../dynamic_steps/model/steps.dart';
import '../../../../../data/models/alert_class.dart';
import '../../../../../data/models/select_package_post.dart';
import '../../../../../data/models/ways_to_choose_emp.dart';
import '../../../../../data/models/ways_to_choose_emp_status.dart';
import '../../../data/indiv_global_data.dart';
import 'branch_item.dart';
import 'choose_worker_item.dart';

class ChooseWorker extends StatelessWidget {
  final GenericCubit<DeliveryEmployee?> genericCubitDeliveryEmployee;
  final GenericCubit<UpdateDeliveryEmployeeStatus> genericCubitChooseWorker;
  final StepDetailsVm stepDetails;

  const ChooseWorker({
    super.key,
    required this.genericCubitChooseWorker,
    required this.stepDetails,
    required this.genericCubitDeliveryEmployee,
  });

  @override
  Widget build(BuildContext context) {
    List<AlertClass> chooseWorkerList = [];
    String deliveryCost =
        "مصاريف التوصيل ${genericCubitDeliveryEmployee.state.data?.deliveryCost}";

    chooseWorkerList.add(
      AlertClass(
        displaySecName: "",
        displayName: 'من التطبيق',
        display: genericCubitDeliveryEmployee.state.data?.byDelivery,
      ),
    );

    chooseWorkerList.add(
      AlertClass(
        displaySecName: "",
        displayName: "من مقر الشركة",
        display:
        genericCubitDeliveryEmployee.state.data!.fromHousing! &&
            genericCubitDeliveryEmployee.state.data!.housingBuilding!.isNotEmpty,
      ),
    );

    chooseWorkerList.add(
      AlertClass(
        displaySecName: deliveryCost,
        displayName: "توصيل للمنزل",
        display: genericCubitDeliveryEmployee.state.data!.byDelivery,
      ),
    );

    chooseWorkerList.add(
      AlertClass(
        displaySecName: "",
        displayName: "من مقر الشركة",
        display:
        genericCubitDeliveryEmployee.state.data!.fromHousing! &&
            genericCubitDeliveryEmployee.state.data!.housingBuilding!.isNotEmpty,
      ),
    );

    return BlocBuilder<GenericCubit<UpdateDeliveryEmployeeStatus>, GenericState<UpdateDeliveryEmployeeStatus>>(
      bloc: genericCubitChooseWorker,
      builder: (context, state) {
        return Center(
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment:
                  !genericCubitDeliveryEmployee.state.data!.byDelivery! ||
                      !genericCubitDeliveryEmployee.state.data!.fromHousing!
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.spaceAround,
                  children: [
                    if (chooseWorkerList[0].display!)
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            genericCubitChooseWorker.update(
                              data: UpdateDeliveryEmployeeStatus(
                                formAppSelect: true,
                                fromCompanySelect: false,
                                formAppSelectAndDelivery: false,
                                fromAppSelectAndReceiveFromCompany: false,
                                showPaymentDelivery: false,
                              ),
                            );
                          },
                          child: ChooseWorkerItem(
                            item: chooseWorkerList[0],
                            isSelectItem:
                            genericCubitChooseWorker.state.data!.formAppSelect,
                          ),
                        ),
                      ),
                    if (chooseWorkerList[0].display! && chooseWorkerList[1].display!)
                      context.horizontalSpace(12),
                    if (chooseWorkerList[1].display!)
                      Expanded( // 🟢 تغليف العنصر الثاني بـ Expanded
                        child: GestureDetector(
                          onTap: () {
                            genericCubitChooseWorker.update(
                              data: UpdateDeliveryEmployeeStatus(
                                formAppSelect: false,
                                fromCompanySelect: true,
                                formAppSelectAndDelivery: false,
                                fromAppSelectAndReceiveFromCompany: false,
                                showPaymentDelivery: false,
                              ),
                            );
                          },
                          child: ChooseWorkerItem(
                            item: chooseWorkerList[1],
                            isSelectItem:
                            genericCubitChooseWorker.state.data!.fromCompanySelect,
                          ),
                        ),
                      ),
                  ],
                ),
                if (genericCubitChooseWorker.state.data!.formAppSelect)
                  Container(
                    padding: const EdgeInsets.only(bottom: 14, top: 32),
                    child: Center(
                      child: Text(
                        "طريقة استلام العاملة",
                        style: context.textTheme.titleMedium?.copyWith(
                          color: context.colors.onSurface,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                if (genericCubitChooseWorker.state.data!.formAppSelect)
                  Row(
                    mainAxisAlignment:
                    !genericCubitDeliveryEmployee.state.data!.byDelivery! ||
                        !genericCubitDeliveryEmployee.state.data!.fromHousing!
                        ? MainAxisAlignment.start
                        : MainAxisAlignment.spaceAround,
                    children: [
                      if (chooseWorkerList[2].display!)
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              genericCubitChooseWorker.update(
                                data: UpdateDeliveryEmployeeStatus(
                                  formAppSelect: true,
                                  fromCompanySelect: false,
                                  formAppSelectAndDelivery: true,
                                  fromAppSelectAndReceiveFromCompany: false,
                                  showPaymentDelivery: true,
                                ),
                              );
                            },
                            child: ChooseWorkerItem(
                              item: chooseWorkerList[2],
                              isSelectItem: genericCubitChooseWorker
                                  .state.data!.formAppSelectAndDelivery,
                              showPayment: genericCubitChooseWorker
                                  .state.data!.showPaymentDelivery,
                            ),
                          ),
                        ),
                      if (chooseWorkerList[2].display! && chooseWorkerList[3].display!)
                        context.horizontalSpace(12),
                      if (chooseWorkerList[3].display!)
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              genericCubitChooseWorker.update(
                                data: UpdateDeliveryEmployeeStatus(
                                  formAppSelect: true,
                                  fromCompanySelect: false,
                                  formAppSelectAndDelivery: false,
                                  fromAppSelectAndReceiveFromCompany: true,
                                  showPaymentDelivery: false,
                                ),
                              );
                            },
                            child: ChooseWorkerItem(
                              item: chooseWorkerList[3],
                              isSelectItem: genericCubitChooseWorker
                                  .state.data!.fromAppSelectAndReceiveFromCompany,
                            ),
                          ),
                        ),
                    ],
                  ),
                if (genericCubitChooseWorker.state.data!.fromCompanySelect ||
                    genericCubitChooseWorker.state.data!.fromAppSelectAndReceiveFromCompany)
                  Center(
                    child: Container(
                      padding: const EdgeInsets.only(bottom: 8, top: 24),
                      child: Text(
                        'اختر الفرع',
                        style: context.textTheme.titleMedium?.copyWith(
                          color: context.colors.onSurface,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                if (genericCubitChooseWorker.state.data!.fromCompanySelect ||
                    genericCubitChooseWorker.state.data!.fromAppSelectAndReceiveFromCompany)
                  Column(
                    children: [
                      BlocConsumer<GenericCubit<DeliveryEmployee?>, GenericState>(
                        bloc: genericCubitDeliveryEmployee,
                        builder: (context, state) {
                          return Container(
                            padding: const EdgeInsets.only(top: 4),
                            child: Column(
                              children: genericCubitDeliveryEmployee
                                  .state.data!.housingBuilding!
                                  .map((housingBuilding) {
                                return BranchItem(
                                  housingBuilding: housingBuilding,
                                  genericCubitDeliveryEmployee:
                                  genericCubitDeliveryEmployee,
                                );
                              }).toList(),
                            ),
                          );
                        },
                        listener: (context, state) {},
                      ),
                    ],
                  ),
                if (genericCubitChooseWorker.state.data!.formAppSelect ||
                    genericCubitChooseWorker.state.data!.fromCompanySelect)
                  BlocConsumer<GenericCubit<DeliveryEmployee?>, GenericState>(
                    bloc: genericCubitDeliveryEmployee,
                    builder: (context, state) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 32, bottom: 18),
                        child: Align(
                          alignment: Alignment.center,
                          child: CustomButton(
                            width: context.widthPct(.3),
                            onPressed:
                            genericCubitChooseWorker.state.data!.fromCompanySelect ||
                                genericCubitChooseWorker
                                    .state
                                    .data!
                                    .fromAppSelectAndReceiveFromCompany
                                ? genericCubitDeliveryEmployee.state.data!.selectBranch
                                ? () {
                              if (genericCubitChooseWorker.state.data!.fromCompanySelect) {
                                BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
                                    .actionStep
                                    .stepDetailsVm = stepDetails;
                                BlocProvider.of<DynamicStepCubit>(
                                  Get.context!,
                                  listen: false,
                                ).selectAndDeliverEmployee(
                                  selectPackagePost: SelectPackagePost(
                                    selectEmployeeFromSite: false,
                                    houseBuildingId: indivGlobalData.houseBuildingId,
                                  ),
                                );
                                Navigator.pop(context);
                              } else if (genericCubitChooseWorker
                                  .state
                                  .data!
                                  .fromAppSelectAndReceiveFromCompany) {
                                BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
                                    .actionStep
                                    .stepDetailsVm = stepDetails;
                                BlocProvider.of<DynamicStepCubit>(
                                  Get.context!,
                                  listen: false,
                                ).selectAndDeliverEmployee(
                                  selectPackagePost: SelectPackagePost(
                                    selectEmployeeFromSite: true,
                                    houseBuildingId: indivGlobalData.houseBuildingId,
                                  ),
                                );
                                Navigator.pop(context);
                              }
                            }
                                : () {
                              customAlertMessage(
                                txt: "اختر الفرع",
                                alertType: "تنبيه",
                              );
                            }
                                : genericCubitChooseWorker.state.data!.formAppSelectAndDelivery
                                ? () {
                              indivGlobalData.houseBuildingId = '';
                              BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false)
                                  .actionStep
                                  .stepDetailsVm = stepDetails;
                              BlocProvider.of<DynamicStepCubit>(
                                Get.context!,
                                listen: false,
                              ).selectAndDeliverEmployee(
                                selectPackagePost: SelectPackagePost(selectEmployeeFromSite: true),
                              );
                              Navigator.pop(context);
                            }
                                : () {
                              customAlertMessage(
                                txt: "اختر العاملة",
                                alertType: "تنبيه",
                              );
                            },
                            text: "التالي",
                            backgroundColor:
                            (genericCubitChooseWorker.state.data!.fromCompanySelect ||
                                genericCubitChooseWorker
                                    .state
                                    .data!
                                    .fromAppSelectAndReceiveFromCompany) &&
                                genericCubitDeliveryEmployee.state.data!.selectBranch
                                ? context.colors.primary
                                : genericCubitChooseWorker.state.data!.formAppSelectAndDelivery
                                ? context.colors.primary
                                : context.colors.primary.withOpacity(.4),
                          ),
                        ),
                      );
                    },
                    listener: (context, state) {},
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}