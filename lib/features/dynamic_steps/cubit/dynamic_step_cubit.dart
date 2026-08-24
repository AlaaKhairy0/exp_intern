import 'package:exp_intern_app/features/address/domain/repo/addresses_repo.dart';
import 'package:exp_intern_app/features/dynamic_steps/controller/dynamic_steps.dart';
import 'package:exp_intern_app/features/dynamic_steps/model/steps.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart';

import '../../../core/constants/services_types.dart';
import '../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../core/cubits/loading_cubit/loading_cubit.dart';
import '../../../core/widgets/custom_alert_child.dart';
import '../../../core/widgets/custom_alert_message.dart';
import '../../../core/widgets/request_item.dart' hide customAlertChild;
import '../../address/data/models/saved_address_post.dart';
import '../../services/hours_service/data/models/selected_package_model.dart';
import '../../services/individual_service/data/models/ways_to_choose_emp.dart';
import '../../services/individual_service/data/models/select_package_post.dart';
import '../../services/individual_service/data/models/ways_to_choose_emp_status.dart';
import '../../services/individual_service/domain/repo/individual_contract_repo.dart';
import '../../services/individual_service/presentation/screens/indivi_packages/components/ways_to_choose_emp/choose_worker.dart';

part 'dynamic_step_state.dart';

@injectable
class DynamicStepCubit extends Cubit<DynamicStepState> {
  final IndividualContractRepo _individualContractRepo;
  final AddressesRepo _addressesRepo;

  DynamicStepCubit(this._individualContractRepo,this._addressesRepo) : super(DynamicStepInitial());
  final Loading loading = Loading();
  StepDetailsVm firstStep = StepDetailsVm();
  ActionStep actionStep = ActionStep();
  String serviceType = '0';
  GenericCubit<bool> selectedPackageWithSanadNote = GenericCubit(data: false);

  /// INDIVIDUAL - HOURLY STEPS
  getFirstStep({
    String? serviceType,
    String? object,
    bool? removeAllRoute,
    bool hourlyPackageSettingFromOffer = false,
    SelectedPackageModel? getPricingDetails,
  }) async {
    loading.show;
    var result = await DynamicStepsController.firstStepAction(
      serviceType: serviceType,
      object: object,
    );
    loading.hide;

    if (result != null) {
      firstStep = result;
      actionStep.stepDetailsVm = firstStep;

      /// HOURLY OFFER DETAILS
      // if (hourlyPackageSettingFromOffer) {
      //   loading.show;
      //   EditableVisibleProperties? editableVisibleProperties =
      //       await HourlyContractController.getEditableVisibleProperties(
      //         stepId: firstStep.stepId,
      //       );
      //   loading.hide;
      //   hourlyGlobalData.createFixedFirstStep = CreateFixedFirstStep(
      //     selectedPackage: getPricingDetails,
      //     packageId: getPricingDetails!.selectedHourlyPricingId,
      //     serviceId: getPricingDetails.serviceId,
      //     promotionCode: getPricingDetails.promotionCode,
      //     // editableVisibleProperties: editableVisibleProperties,
      //   );
      // }
      checkResultAction(
        stepDetails: result,
        isFirstStep: true,
        removeAllRoutes: removeAllRoute ?? false,
      );
    }
  }

  savedAddressLocation({String? selectedLocationId}) async {
    loading.show;
    ActionStep? result;
    if (serviceType == ServicesTypes.hoursService.toString()) {
      // result = await HourlyContractController.savedAddressLocationAction(
      //   stepId: firstStep.stepId,
      //   savedAddressLocation: selectedLocationId,
      //   hourlyServiceId: hourlyGlobalData.serviceId!,
      // );
    } else {
      var response = await _individualContractRepo.savedAddressLocationAction(
        stepId: firstStep.stepId!,
        savedAddressLocation: selectedLocationId!,
      );
      response.fold((l) => result = null, (r) => result = r);
    }
    loading.hide;
    if (result != null) {
      checkResultAction(stepDetails: result!.stepDetailsVm!);
    }
  }

  addAddress({SaveAddressPost? saveAddressPost, String? cityId}) async {
    loading.show;
    if (
    // serviceType == ServiceType.offerServiceType ||
    serviceType == ServicesTypes.individualService.toString() ||
        serviceType == ServicesTypes.hoursService.toString()) {
      // String? serviceId = hourlyGlobalData.serviceId;
      ActionStep? result;
      var response =
      // serviceType == ServicesTypes.hoursService.toString()
      //     ? await HourlyContractController.addNewSavedAddressAction(
      //       saveAddressPost: saveAddressPost,
      //       serviceId: serviceId,
      //       stepId: firstStep.stepId,
      //     )
      //     :
      await _addressesRepo.addNewAddress(
        newAddress: saveAddressPost!,
      );
      response.fold((l) => result = null, (r) => result = r);
      loading.hide;
      if (result != null) {
        checkResultAction(stepDetails: result!.stepDetailsVm!);
      }
    } else {
      // var result = await ContactAddressController.addNewSavedAddressFromProfile(
      //   saveAddressPost: saveAddressPost,
      // );

      // loading.hide;
      // if (result != null) {
      //   loading.show;
      //   await BlocProvider.of<SavedAddressCubit>(
      //     Get.context!,
      //   ).getSavedAddressAddSuccess();
      //   loading.hide;
      //   await customAlertMessage(
      //     txt: result,
      //     alertType: AlertType.success.tr,
      //     onClick: () {
      //       goBack();
      //     },
      //   );
      //   goBack();
      //   goBack();
      // }
    }
  }
  selectProfession({required String professionGroupId}) async {
    loading.show;

    ActionStep? result;
    var response = await _individualContractRepo.selectProfessionAction(
      professionGroupId: professionGroupId,
    );
    response.fold((l) => result = null, (r) => result = r);
    loading.hide;
    if (result != null) {
      checkResultAction(
        stepDetails: result!.stepDetailsVm!,
        args: professionGroupId,
      );
    }
  }

  selectNationality({required String resourceGroupId}) async {
    loading.show;

    ActionStep? result;
    var response = await _individualContractRepo.selectNationalityAction(
      stepId: firstStep.stepId!,
      resourceGroupId: resourceGroupId,
    );
    response.fold((l) => result = null, (r) => result = r);

    loading.hide;
    if (result != null) {
      checkResultAction(stepDetails: result!.stepDetailsVm!);
    }
  }

  selectPackage({required SelectPackagePost selectPackagePost}) async {
    loading.show;

    ActionStep? result;
    var response = await _individualContractRepo.selectPackageAction(
      selectPackagePost: selectPackagePost,
    );
    response.fold((l) => result = null, (r) => result = r);

    loading.hide;

    if (result != null) {
      checkResultAction(stepDetails: result!.stepDetailsVm!);
    }
  }

  // selectPackageWithSanadNote(bool withNote) {
  //   selectedPackageWithSanadNote.update(data: withNote);
  // }
  //
  selectAndDeliverEmployee({
    required SelectPackagePost selectPackagePost,
  }) async {
    loading.show;
    ActionStep? result;
    var response = await _individualContractRepo.selectAndDeliverEmployee(
      selectPackagePost: selectPackagePost,
    );
    response.fold((l) => result = null, (r) => result = r);

    loading.hide;
    if (result != null) {
      checkResultAction(stepDetails: result!.stepDetailsVm!);
    }
  }

  selectEmployee({required String employeeId}) async {
    loading.show;
    ActionStep? result;

    var response = await _individualContractRepo.selectEmployeeAction(
      employeeId: employeeId,
    );
    response.fold((l) => result = null, (r) => result = r);

    loading.hide;

    if (result != null) {
      checkResultAction(stepDetails: result!.stepDetailsVm!);
    }
  }

  contractDetailsPost() async {
    loading.show;
    ActionStep? result;

    var response = await _individualContractRepo.contractDetailsPostAction();
    response.fold((l) => result = null, (r) => result = r);

    loading.hide;
    if (result != null) {
      checkResultAction(stepDetails: result!.stepDetailsVm!);
    }
  }

  // continueWithoutEmp({String? stepId, String? contactId}) async {
  //   loading.show;
  //   var result =
  //       await IndividualContractRequestController.continueWithoutEmpAction(
  //         stepId: stepId,
  //       );
  //
  //   loading.hide;
  //   if (result != null) {
  //     checkResultAction(stepDetails: result.stepDetailsVm!);
  //   }
  // }
  //
  // completeProfile({required CompleteProfilePost completeProfilePost}) async {
  //   loading.show;
  //   ActionStep? result = await ContactController.completeProfile(
  //     completeProfilePost: completeProfilePost,
  //     stepId: BlocProvider.of<DynamicStepCubit>(
  //       Get.context!,
  //       listen: false,
  //     ).firstStep.stepId,
  //     serviceType: BlocProvider.of<DynamicStepCubit>(
  //       Get.context!,
  //       listen: false,
  //     ).serviceType,
  //     stepType: BlocProvider.of<DynamicStepCubit>(
  //       Get.context!,
  //       listen: false,
  //     ).serviceType,
  //   );
  //
  //   loading.hide;
  //   if (result != null) {
  //     checkResultAction(stepDetails: result.stepDetailsVm!);
  //   }
  // }

  createContract() async {
    loading.show;
    ActionStep? result;
    if (serviceType == ServicesTypes.individualService.toString()
    // ||
    // serviceType == ServiceType.offerServiceType
    ) {
      final response = await _individualContractRepo.createContractAction();
      response.fold((l) => result = null, (r) => result = r);
    } else if (serviceType == ServicesTypes.hoursService.toString()) {
      // result = await HourlyContractController.createContractAction(
      //   stepId: firstStep.stepId!,
      // );
    }
    loading.hide;
    if (result != null) {
      if (serviceType == ServicesTypes.individualService.toString()
      // ||
      // serviceType == ServiceType.offerServiceType
      ) {
        // AppsFlyerData().appFlyerLogEvent(
        //   EventNames.createIndividualContract,
        //   {},
        // );
        // FireBaseHandling.logEvent(
        //   eventName: EventNames.createIndividualContract,
        //   eventValues: {},
        // );
      } else if (serviceType == ServicesTypes.hoursService.toString()) {
        // AppsFlyerData().appFlyerLogEvent(EventNames.createHourlyContract, {});
        // FireBaseHandling.logEvent(
        //   eventName: EventNames.createHourlyContract,
        //   eventValues: {},
        // );
      }
      checkResultAction(stepDetails: result!.stepDetailsVm!);
    }
  }

  nextStepAction() {
    checkResultAction(stepDetails: actionStep.stepDetailsVm!);
  }

  getStepDetailsByActionName({
    String? actionName,
    String? serviceType,
    dynamic args,
  }) async {
    loading.show;
    var result = await DynamicStepsController.stepDetailsByActionName(
      stepId: firstStep.stepId,
      actionName: actionName,
      serviceType: serviceType,
    );
    loading.hide;

    if (result != null) {
      actionStep.stepDetailsVm = result;
      checkResultAction(
        stepDetails: result,
        actionName: actionStep.stepDetailsVm!.name,
        args: args,
      );
    }
  }

  // backPrev() async {
  //   if (actionStep.stepDetailsVm!.stepKeyword?.toLowerCase() ==
  //       "FirstStep".toLowerCase()) {
  //     if (Navigator.canPop(Get.context!)) {
  //       goBack();
  //     } else {
  //       goToWithRemoveRoute(screenNames: ScreenNames.introScreen);
  //     }
  //   } else if (actionStep.stepDetailsVm!.previousStepAction != null) {
  //     await getStepDetailsByActionName(
  //       serviceType: serviceType.toString(),
  //       actionName: actionStep.stepDetailsVm!.previousStepAction,
  //     );
  //   }
  // }

  getAlternativeStep({String? actionName, String? serviceType}) async {
    loading.show;
    StepDetailsVm? result = await DynamicStepsController.alternativeStep(
      actionName: actionName,
      serviceType: serviceType,
      stepId: firstStep.stepId,
    );
    loading.hide;

    if (result != null) {
      checkResultAction(stepDetails: result);
    }
  }

  // selectRenewPricing({required String pricingId}) async {
  //   loading.show;
  //   var result = await IndividualContractProcedure.selectRenewPricingAction(
  //     stepId: firstStep.stepId,
  //     pricingId: pricingId,
  //   );
  //   loading.hide;
  //   if (result != null) {
  //     checkResultAction(stepDetails: result.stepDetailsVm!);
  //   }
  // }
  //
  // createRenewProcedure() async {
  //   loading.show;
  //   var result = await IndividualContractProcedure.createRenewProcedure(
  //     stepId: firstStep.stepId,
  //   );
  //   if (result != null) {
  //     checkResultAction(stepDetails: result.stepDetailsVm!);
  //   }
  //   loading.hide;
  // }

  /// POP UU ACTION
  // questionnaire() async {
  //   GenericCubit<List<CovidQuestionnaire>> questionCovidQuestionnaireListCubit =
  //       GenericCubit(data: []);
  //   GenericCubit<bool> isUserCompleteQuestionCubit = GenericCubit(data: true);
  //   GenericCubit<bool> isisUserSelectValidDataCubit = GenericCubit(data: true);
  //
  //   List<CovidQuestionnaire> questionnaire =
  //       await QuestionnaireController.getQuestionnaire();
  //   questionCovidQuestionnaireListCubit.update(data: questionnaire);
  //
  //   customAlertChild(
  //     context: Get.context!,
  //     title: HourlyTR.questionnaire.tr,
  //     child: QuestionItem(
  //       questionCubit: questionCovidQuestionnaireListCubit,
  //       isisUserSelectValidDataCubit: isisUserSelectValidDataCubit,
  //       isUserCompleteQuestionCubit: isUserCompleteQuestionCubit,
  //       onPressed: () async {
  //         goBack();
  //         loading.show;
  //         ActionStep? result =
  //             await HourlyContractController.nextCovidQuestionnaire(
  //               stepId: firstStep.stepId,
  //             );
  //         loading.hide;
  //         if (result != null) {
  //           checkResultAction(stepDetails: result.stepDetailsVm!);
  //         }
  //       },
  //     ),
  //   );
  // }

  getDeliveryMethod({required StepDetailsVm stepDetails}) async {
    /// INDIV DELIVERY EMPLOYEE
    GenericCubit<DeliveryEmployee?> genericCubitDeliveryEmployee =
        GenericCubit();
    GenericCubit<UpdateDeliveryEmployeeStatus> genericCubitChooseWorker =
        GenericCubit(data: UpdateDeliveryEmployeeStatus());

    loading.show;
    final result = await _individualContractRepo.getWaysToChooseEmp();
    loading.hide;
    result.fold((failure) {}, (waysToChooseEmp) {
      genericCubitDeliveryEmployee.update(data: waysToChooseEmp);
      customAlertChild(
        context: Get.context!,
        title: 'كيف تريد اختيار العاملة',
        child: ChooseWorker(
          stepDetails: stepDetails,
          genericCubitDeliveryEmployee: genericCubitDeliveryEmployee,
          genericCubitChooseWorker: genericCubitChooseWorker,
        ),
      );
    });
  }

  // unAvailableEmployee(StepDetailsVm stepDetails) {
  //   customAlertOptional(
  //     title: stepDetails.description.toString(),
  //     alertType: AlertType.sorry.tr,
  //     onTap: () {
  //       generalData.cityId = null;
  //       generalData.districtId = null;
  //       goToScreenpopAndPushNamed(
  //         screenNames: ScreenNames.createLeadIndiv,
  //         arguments: null,
  //       );
  //     },
  //     onCancel: () {
  //       goBack();
  //     },
  //   );
  // }

  // contactBlocked() {
  //   customAlertOptional(
  //     title: actionStep.stepDetailsVm!.description.toString(),
  //     alertType: AlertType.sorry.tr,
  //     onTap: () {
  //       goToScreenpopAndPushNamed(screenNames: ScreenNames.callUs);
  //     },
  //     onCancel: () {
  //       goBack();
  //     },
  //   );
  // }

  /// HOURLY STEPS
  // selectPackagePricingHourly({
  //   required SelectPackageHourlyPost selectPackageHourlyPost,
  //   String? stepId,
  // }) async {
  //   loading.show;
  //
  //   var result = await HourlyContractController.selectPackage(
  //     selectPackageHourlyPost: selectPackageHourlyPost,
  //     stepId: stepId,
  //   );
  //   loading.hide;
  //
  //   if (result != null) {
  //     checkResultAction(
  //       stepDetails: result.stepDetailsVm!,
  //       args: selectPackageHourlyPost,
  //     );
  //   }
  // }

  // selectFixedHourlyPackage({required String selectedPricingId}) async {
  //   loading.show;
  //
  //   ActionStep? result = await HourlyContractController.getNextFixedPackage(
  //     stepId: firstStep.stepId,
  //     selectedPricingId: selectedPricingId,
  //   );
  //
  //   loading.hide;
  //
  //   if (result != null) {
  //     checkResultAction(stepDetails: result.stepDetailsVm!);
  //   }
  // }
  //
  // nextExpectedVisits({required String postponedDates}) async {
  //   loading.show;
  //   ActionStep? result = await HourlyContractController.expectedVisits(
  //     stepId:
  //         BlocProvider.of<DynamicStepCubit>(
  //           Get.context!,
  //           listen: false,
  //         ).firstStep.stepId,
  //     postponedDates: postponedDates,
  //   );
  //   loading.hide;
  //   if (result != null) {
  //     checkResultAction(stepDetails: result.stepDetailsVm!);
  //   }
  // }

  /// CHECK ACTION RETURN IF UI PAGE OR METHOD NEED TO IMPLEMENT
  checkResultAction({
    required StepDetailsVm stepDetails,
    String? actionName,
    dynamic args,
    bool isFirstStep = false,
    bool removeAllRoutes = false,
  }) async {
    if (stepDetails.stepType == 3) {
      /// STRATEGY
      actionStep.stepDetailsVm = stepDetails;
      switch (stepDetails.action) {
        case 'SavedAddresses':
          // savedAddresses();
          break;
        case 'CreateContract':
          createContract();
          break;
        default:
          break;
      }
    } else if (stepDetails.stepType == 2 || stepDetails.stepType == 8) {
      /// SCREEN UI
      actionStep.stepDetailsVm = stepDetails;
      reDirectToScreen(
        stepAction: actionName ?? stepDetails.name,
        args: args,
        removeAllRoute: removeAllRoutes,
        isFirstStep: isFirstStep,
      );
    } else if (stepDetails.stepType == 6) {
      /// POP UP
      if (stepDetails.action == "CovidQuestionnaire") {
        // questionnaire();
      } else if (stepDetails.action == "SelectAndDeliverEmployee") {
        getDeliveryMethod(stepDetails: stepDetails);
      } else if (stepDetails.action == "UnAvailableEmployee") {
        // unAvailableEmployee(stepDetails);
      } else if (stepDetails.action == "ContactBlocked") {
        // contactBlocked();
      } else if (stepDetails.action == "ConfirmNafath") {
        // confirmNafath();
      }
    }
  }

  // void confirmNafath() async {
  //   loading.show;
  //   NafathDataModel? dataFromNafath =
  //       await AccountController.getContactDataFromNafath();
  //
  //   if (dataFromNafath != null) {
  //     customAlertChild(
  //       context: Get.context!,
  //       title: AppWords.nafathIsConfirmed.tr,
  //       titleSize: 24.sp,
  //       barrierDismissible: true,
  //       //todo return to false
  //       willPopScope: true,
  //       //todo return to false
  //       onPopScope: () {
  //         backPrev();
  //       },
  //       child: NafathConfirmDialogChildren(nafathDataModel: dataFromNafath),
  //     );
  //   }
  //   loading.hide;
  // }
}

void reDirectToScreen({
  required String? stepAction,
  dynamic args,
  required bool isFirstStep,
  required bool removeAllRoute,
}) {
  if (stepAction == null) return;

  if (removeAllRoute) {
    Get.offAllNamed(stepAction, arguments: args);
    return;
  }

  if (isFirstStep) {
    Get.toNamed(stepAction, arguments: args);
  } else {
    Get.offNamed(stepAction, arguments: args);
  }
}
