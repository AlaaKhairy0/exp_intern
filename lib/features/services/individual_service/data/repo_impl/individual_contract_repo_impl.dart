import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Indiv_employee_item.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Individual_package_details.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/document.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/indiv_employee_filtter.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/indiviual_sucess_model.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/skills_filter.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/ways_to_choose_emp.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/profession_model.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/select_package_post.dart';
import 'package:injectable/injectable.dart';

import '../../../../dynamic_steps/model/steps.dart';
import '../../domain/repo/individual_contract_repo.dart';
import '../data_source/individual_service_data_source.dart';
import '../models/individual_packages_model.dart';

@LazySingleton(as: IndividualContractRepo)
class IndividualContractRepoImpl implements IndividualContractRepo {
  final IndividualContractDataSource _dataSource;

  IndividualContractRepoImpl(this._dataSource);

  @override
  Future<ActionStep?> savedAddressLocationAction({
    required String savedAddressLocation,
    required String stepId,
  }) async {
    return await _dataSource.savedAddressLocationAction(
      savedAddressLocation: savedAddressLocation,
      stepId: stepId,
    );
  }

  @override
  Future<ActionStep?> selectProfessionAction({
    required String professionGroupId,
  }) async {
    return await _dataSource.selectProfessionAction(
      professionGroupId: professionGroupId,
    );
  }

  @override
  Future<ActionStep?> selectNationalityAction({
    required String stepId,
    required String resourceGroupId,
  }) async {
    return await _dataSource.selectNationalityAction(
      stepId: stepId,
      resourceGroupId: resourceGroupId,
    );
  }

  @override
  Future<List<ProfessionModel>?> getAvailableProfessions({
    String? serviceType,
  }) async {
    return await _dataSource.getAvailableProfessions(
      serviceType: serviceType,
    );
  }

  @override
  Future<List<Item>?> getAvailableResourceGroup({
    String? serviceId,
  }) async {
    return await _dataSource.getAvailableResourceGroup();
  }

  @override
  Future<IndividualPackagesModel?> getIndividualPricing({
    String? professionGroupId,
    String? resourceGroupId,
    String? promotionCode,
  }) async {
    return await _dataSource.getIndividualPricing(
      professionGroupId: professionGroupId,
      resourceGroupId: resourceGroupId,
      promotionCode: promotionCode,
    );
  }

  @override
  Future<ActionStep?> selectPackageAction({
    required SelectPackagePost selectPackagePost,
  }) async {
    return await _dataSource.selectPackageAction(
      selectPackagePost: selectPackagePost,
    );
  }

  @override
  Future<DeliveryEmployee?> getWaysToChooseEmp() async {
    return await _dataSource.getWaysToChooseEmp();
  }

  @override
  Future<ActionStep?> selectAndDeliverEmployee({
    required SelectPackagePost selectPackagePost,
  }) async {
    return await _dataSource.selectAndDeliverEmployee(
      selectPackagePost: selectPackagePost,
    );
  }

  @override
  Future<EmployeeItem?> getAvailableEmployees({
    required int pageSize,
    required int pageNum,
  }) async {
    return await _dataSource.getAvailableEmployees(
      pageNum: pageNum,
      pageSize: pageSize,
    );
  }

  @override
  Future<IndivPackageDetails?> getContractDetails() async {
    return await _dataSource.getContractDetails();
  }

  @override
  Future<ActionStep?> selectEmployeeAction({
    required String employeeId,
  }) async {
    return await _dataSource.selectEmployeeAction(
      employeeId: employeeId,
    );
  }

  @override
  Future<ActionStep?> contractDetailsPostAction() async {
    return await _dataSource.contractDetailsPostAction();
  }

  @override
  Future<ActionStep?> createContractAction() async {
    return await _dataSource.createContractAction();
  }

  @override
  Future<List<SkillsFilter>?> getSkillsEmployee() async {
    return await _dataSource.getSkillsEmployee();
  }

  @override
  Future<DocumentModel?> getRequestTemplate() async {
    return await _dataSource.getRequestTemplate();
  }

  @override
  Future<IndividualSuccessModel?> getIndividualSuccess() async {
    return await _dataSource.getIndividualSuccess();
  }

  @override
  Future<EmployeeItem?> filteredEmployees({
    required int pageSize,
    required int pageNum,
    required IndivEmployeeFilter filterCriteria,
  }) async {
    return await _dataSource.filteredEmployees(
      pageNum: pageNum,
      pageSize: pageSize,
      filterCriteria: filterCriteria,
    );
  }
}