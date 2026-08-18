import 'package:dartz/dartz.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/document.dart';
import '../../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../../core/network/error/failure.dart';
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
  Future<Either<Failure, List<ProfessionModel>>> getAvailableProfessions({
    String? serviceType,
  });

  Future<Either<Failure, List<Item>>> getAvailableResourceGroup();

  Future<Either<Failure, IndividualPackagesModel>> getIndividualPricing({
    String? professionGroupId,
    String? resourceGroupId,
    String? promotionCode,
  });

  Future<Either<Failure, DeliveryEmployee>> getWaysToChooseEmp();

  Future<Either<Failure, EmployeeItem>> getAvailableEmployees({
    required int pageSize,
    required int pageNum,
  });
  Future<Either<Failure, EmployeeItem>> filteredEmployees({
    required int pageSize,
    required int pageNum,
    required IndivEmployeeFilter filterCriteria,
  });

  Future<Either<Failure, IndivPackageDetails>> getContractDetails();

  Future<Either<Failure, List<SkillsFilter>>> getSkillsEmployee();
  Future<Either<Failure, DocumentModel>> getRequestTemplate();
  Future<Either<Failure, IndividualSuccessModel>> getIndividualSuccess();

  Future<Either<Failure, ActionStep>> savedAddressLocationAction({
    required String savedAddressLocation,
    required String stepId,
  });

  Future<Either<Failure, ActionStep>> selectProfessionAction({
    required String professionGroupId,
  });

  Future<Either<Failure, ActionStep>> selectNationalityAction({
    required String stepId,
    required String resourceGroupId,
  });

  Future<Either<Failure, ActionStep>> selectPackageAction({
    required SelectPackagePost selectPackagePost,
  });

  Future<Either<Failure, ActionStep>> selectAndDeliverEmployee({
    required SelectPackagePost selectPackagePost,
  });

  Future<Either<Failure, ActionStep>> selectEmployeeAction({
    required String employeeId,
  });

  Future<Either<Failure, ActionStep>> contractDetailsPostAction();

  Future<Either<Failure, ActionStep>> createContractAction();
}
