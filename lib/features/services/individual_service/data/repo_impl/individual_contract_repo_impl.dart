import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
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

import '../../../../../core/network/error/exception.dart';
import '../../../../../core/network/error/failure.dart';
import '../../../../../core/network/error/repo_error_handler.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../../../dynamic_steps/model/steps.dart';
import '../../domain/repo/individual_contract_repo.dart';
import '../data_source/individual_service_data_source.dart';
import '../models/individual_packages_model.dart';

@LazySingleton(as: IndividualContractRepo)
class IndividualContractRepoImpl implements IndividualContractRepo {
  final IndividualContractDataSource _dataSource;

  IndividualContractRepoImpl(this._dataSource);

  @override
  Future<Either<Failure, ActionStep>> savedAddressLocationAction({
    required String savedAddressLocation,
    required String stepId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.savedAddressLocationAction(
        savedAddressLocation: savedAddressLocation,
        stepId: stepId,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, ActionStep>> selectProfessionAction({
    required String professionGroupId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.selectProfessionAction(
        professionGroupId: professionGroupId,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, ActionStep>> selectNationalityAction({
    required String stepId,
    required String resourceGroupId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.selectNationalityAction(
        stepId: stepId,
        resourceGroupId: resourceGroupId,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<ProfessionModel>>> getAvailableProfessions({
    String? serviceType,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getAvailableProfessions(
        serviceType: serviceType,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<Item>>> getAvailableResourceGroup({
    String? serviceId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getAvailableResourceGroup();

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, IndividualPackagesModel>> getIndividualPricing({
    String? professionGroupId,
    String? resourceGroupId,
    String? promotionCode,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getIndividualPricing(
        professionGroupId: professionGroupId,
        resourceGroupId: resourceGroupId,
        promotionCode: promotionCode,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, ActionStep>> selectPackageAction({
    required SelectPackagePost selectPackagePost,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.selectPackageAction(
        selectPackagePost: selectPackagePost,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, DeliveryEmployee>> getWaysToChooseEmp() {
    return repositoryHandler(() async {
      final response = await _dataSource.getWaysToChooseEmp();

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, ActionStep>> selectAndDeliverEmployee({
    required SelectPackagePost selectPackagePost,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.selectAndDeliverEmployee(
        selectPackagePost: selectPackagePost,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, EmployeeItem>> getAvailableEmployees({
    required int pageSize,
    required int pageNum,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getAvailableEmployees(
        pageNum: pageNum,
        pageSize: pageSize,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, IndivPackageDetails>> getContractDetails() {
    return repositoryHandler(() async {
      final response = await _dataSource.getContractDetails();

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, ActionStep>> selectEmployeeAction({
    required String employeeId,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.selectEmployeeAction(
        employeeId: employeeId,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, ActionStep>> contractDetailsPostAction() {
    return repositoryHandler(() async {
      final response = await _dataSource.contractDetailsPostAction();

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, ActionStep>> createContractAction() {
    return repositoryHandler(() async {
      final response = await _dataSource.createContractAction();

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, List<SkillsFilter>>> getSkillsEmployee() {
    return repositoryHandler(() async {
      final response = await _dataSource.getSkillsEmployee();

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, DocumentModel>> getRequestTemplate() {
    return repositoryHandler(() async {
      final response = await _dataSource.getRequestTemplate();

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, IndividualSuccessModel>> getIndividualSuccess() {
    return repositoryHandler(() async {
      final response = await _dataSource.getIndividualSuccess();

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, EmployeeItem>> filteredEmployees({required int pageSize, required int pageNum, required IndivEmployeeFilter filterCriteria}) {
    return repositoryHandler(() async {
      final response = await _dataSource.filteredEmployees(
        pageNum: pageNum,
        pageSize: pageSize,
        filterCriteria: filterCriteria,
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }
}