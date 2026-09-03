import 'package:exp_intern_app/features/services/individual_service/data/models/document.dart';
import '../../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../dynamic_steps/model/steps.dart';
import '../../data/models/Indiv_employee_item.dart';
import '../../data/models/Individual_package_details.dart';
import '../../data/models/indiv_employee_filtter.dart';
import '../../data/models/indiviual_sucess_model.dart';
import '../../data/models/skills_filter.dart';
import '../../data/models/ways_to_choose_emp.dart';
import '../../data/models/individual_packages_model.dart';
import '../../data/models/profession_model.dart';
import '../../data/models/select_package_post.dart';

abstract class IndividualContractRepo {
  Future<List<ProfessionModel>?> getAvailableProfessions({
    String? serviceType,
  });

  Future<List<Item>?> getAvailableResourceGroup();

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

  Future<List<SkillsFilter>?> getSkillsEmployee();

  Future<DocumentModel?> getRequestTemplate();

  Future<IndividualSuccessModel?> getIndividualSuccess();

  Future<ActionStep?> savedAddressLocationAction({
    required String savedAddressLocation,
    required String stepId,
  });

  Future<ActionStep?> selectProfessionAction({
    required String professionGroupId,
  });

  Future<ActionStep?> selectNationalityAction({
    required String stepId,
    required String resourceGroupId,
  });

  Future<ActionStep?> selectPackageAction({
    required SelectPackagePost selectPackagePost,
  });

  Future<ActionStep?> selectAndDeliverEmployee({
    required SelectPackagePost selectPackagePost,
  });

  Future<ActionStep?> selectEmployeeAction({
    required String employeeId,
  });

  Future<ActionStep?> contractDetailsPostAction();

  Future<ActionStep?> createContractAction();
}