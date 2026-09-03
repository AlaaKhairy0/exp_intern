import 'dart:convert';
import 'package:exp_intern_app/features/services/individual_service/data/models/profession_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../../core/services/app_services.dart';
import '../../../../../core/utility/api_endpoints.dart';
import '../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../../../dynamic_steps/model/steps.dart';
import '../models/Indiv_employee_item.dart';
import '../models/Individual_package_details.dart';
import '../models/document.dart';
import '../models/indiv_employee_filtter.dart';
import '../models/indiviual_sucess_model.dart';
import '../models/skills_filter.dart';
import '../models/ways_to_choose_emp.dart';
import '../models/individual_packages_model.dart';
import '../models/select_package_post.dart';

abstract class IndividualContractDataSource {
  Future<IndividualPackagesModel?> getIndividualPricing({
    String? professionGroupId,
    String? resourceGroupId,
    String? promotionCode,
  });

  Future<DeliveryEmployee?> getWaysToChooseEmp();

  Future<EmployeeItem?> getAvailableEmployees({
    required int pageSize,
    required int pageNum,
  });

  Future<EmployeeItem?> filteredEmployees({
    required int pageSize,
    required int pageNum,
    required IndivEmployeeFilter filterCriteria,
  });

  Future<IndivPackageDetails?> getContractDetails();

  Future<DocumentModel?> getRequestTemplate();

  Future<IndividualSuccessModel?> getIndividualSuccess();

  Future<ActionStep?> savedAddressLocationAction({
    required String savedAddressLocation,
    required String stepId,
  });

  Future<List<ProfessionModel>?> getAvailableProfessions({
    String? serviceType,
  });

  Future<ActionStep?> selectPackageAction({
    required SelectPackagePost selectPackagePost,
  });

  Future<ActionStep?> selectAndDeliverEmployee({
    required SelectPackagePost selectPackagePost,
  });

  Future<ActionStep?> contractDetailsPostAction();

  Future<ActionStep?> selectEmployeeAction({
    required String employeeId,
  });

  Future<ActionStep?> createContractAction();

  Future<ActionStep?> selectProfessionAction({
    required String professionGroupId,
  });

  Future<List<Item>?> getAvailableResourceGroup();

  Future<ActionStep?> selectNationalityAction({
    required String stepId,
    required String resourceGroupId,
  });

  Future<List<SkillsFilter>?> getSkillsEmployee();
}

@LazySingleton(as: IndividualContractDataSource)
class IndividualContractDataSourceImpl implements IndividualContractDataSource {

  @override
  Future<IndividualPackagesModel?> getIndividualPricing({
    String? professionGroupId,
    String? resourceGroupId,
    String? promotionCode,
  }) async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final url = '${ApiEndpoints.indiviPricing}?StepId=$stepId&ProfessionGroupId=${professionGroupId ?? ''}&ResourceGroupId=${resourceGroupId ?? ''}&PromotionCode=${promotionCode ?? ''}';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? IndividualPackagesModel.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<DeliveryEmployee?> getWaysToChooseEmp() async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final url = '${ApiEndpoints.waysToChooseEmp}?StepId=$stepId';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? DeliveryEmployee.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<ActionStep?> savedAddressLocationAction({
    required String savedAddressLocation,
    required String stepId,
  }) async {
    final details = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final url = '${details?.controller}/${details?.action}?selectedLocationId=$savedAddressLocation&stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<ActionStep?> selectPackageAction({
    required SelectPackagePost selectPackagePost,
  }) async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final details = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final url = '${details?.controller}/${details?.action}?stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: selectPackagePost.toJson(),
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<ActionStep?> selectEmployeeAction({
    required String employeeId,
  }) async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final details = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final url = '${details?.controller}/${details?.action}?stepId=$stepId&employeeId=$employeeId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<ActionStep?> createContractAction() async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final details = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final url = '${details?.controller}/${details?.action}?stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<ActionStep?> selectProfessionAction({
    required String professionGroupId,
  }) async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final details = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final url = '${details?.controller}/${details?.action}?stepId=$stepId&ProfessionGroupId=$professionGroupId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<ActionStep?> selectNationalityAction({
    required String stepId,
    required String resourceGroupId,
  }) async {
    final details = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final url = 'api/${details?.controller}/${details?.action}?stepId=$stepId&ResourceGroupId=$resourceGroupId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<List<ProfessionModel>?> getAvailableProfessions({
    String? serviceType,
  }) async {
    final url = '${ApiEndpoints.availableProfessions}?serviceType=${serviceType ?? ''}';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
        .map((item) => ProfessionModel.fromJson(item as Map<String, dynamic>))
        .toList()
        : null;
  }

  @override
  Future<List<Item>?> getAvailableResourceGroup() async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final url = '${ApiEndpoints.indiviAvailableResourceGroups}?stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
        .map((item) => Item.fromJson(item as Map<String, dynamic>))
        .toList()
        : null;
  }

  @override
  Future<ActionStep?> selectAndDeliverEmployee({
    required SelectPackagePost selectPackagePost,
  }) async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final details = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final url = '${details?.controller}/${details?.action}?stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: selectPackagePost.toJson(),
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<EmployeeItem?> getAvailableEmployees({
    required int pageSize,
    required int pageNum,
  }) async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final url = '${ApiEndpoints.availableEmployees}?stepId=$stepId&pageNumber=$pageNum&pageSize=$pageSize';

    final responseData = await AppService.callService(
      actionType: ActionType.post,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? EmployeeItem.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<IndivPackageDetails?> getContractDetails() async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final url = '${ApiEndpoints.indiviContractDetails}?stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? IndivPackageDetails.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<ActionStep?> contractDetailsPostAction() async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final details = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final url = '${details?.controller}/${details?.action}?stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? ActionStep.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<List<SkillsFilter>?> getSkillsEmployee() async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final url = '${ApiEndpoints.employeeSkillFilter}?stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? (json.decode(responseData) as List)
        .map((item) => SkillsFilter.fromJson(item as Map<String, dynamic>))
        .toList()
        : null;
  }

  @override
  Future<DocumentModel?> getRequestTemplate() async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final details = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final url = '${details?.controller}/${details?.action}?stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? DocumentModel.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<IndividualSuccessModel?> getIndividualSuccess() async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final details = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).actionStep.stepDetailsVm;
    final isPost = details?.httpMethod?.toLowerCase() == 'post';
    final url = '${details?.controller}/${details?.action}?stepId=$stepId';

    final responseData = await AppService.callService(
      actionType: isPost ? ActionType.post : ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData != null
        ? IndividualSuccessModel.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }

  @override
  Future<EmployeeItem?> filteredEmployees({
    required int pageSize,
    required int pageNum,
    required IndivEmployeeFilter filterCriteria,
  }) async {
    final stepId = BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).firstStep.stepId ?? '';
    final url = '${ApiEndpoints.indiviFilteredEmployees}?stepId=$stepId&pageNumber=$pageNum&pageSize=$pageSize';

    final responseData = await AppService.callService(
      actionType: ActionType.post,
      apiName: url,
      body: filterCriteria.toJson(),
    );

    return responseData != null
        ? EmployeeItem.fromJson(json.decode(responseData) as Map<String, dynamic>)
        : null;
  }
}