import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/cubits/loading_cubit/loading_cubit.dart';
import 'package:exp_intern_app/core/di/injection.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Indiv_employee_item.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/skills_filter.dart';
import 'package:exp_intern_app/features/services/individual_service/domain/repo/individual_contract_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../core/utils/routes_manager.dart';
import '../../../data/models/indiv_employee_filtter.dart';

class EmployeesData {
  Loading loading = Loading();
  int pageNum = 0;
  int pageSize = 10;
  bool loadMore = false;
  List<String> skillsId = [];
  final IndividualContractRepo _repo = instance<IndividualContractRepo>();
  GenericCubit<EmployeeItem> availableEmployeesCubit = GenericCubit();
  IndivEmployeeFilter indivEmployeeFilter = IndivEmployeeFilter();
  GenericCubit<MarriedType?> getMarriedTypeCubit = GenericCubit();
  GenericCubit<ExperienceTypes?> getExperienceTypesCubit = GenericCubit();
  GenericCubit<ReligionTypes?> getReligionTypesCubit = GenericCubit();
  GenericCubit<List<SkillsFilter>?> getSkillsEmployeeCubit = GenericCubit();

  initData() async {
    loading.show;
    pageNum++;
    final result = await _repo.getAvailableEmployees(
      pageSize: pageSize,
      pageNum: pageNum,
    );
    result.fold(
      (failure) {
        pageNum--;
      },
      (availableEmployees) {
        if (pageNum > 1) {
          availableEmployeesCubit.state.data?.model?.addAll(
            availableEmployees.model as List<EmployeeInfo>,
          );
          if (availableEmployees.totalCount !=
              availableEmployeesCubit.state.data?.model?.length) {
            loadMore = true;
          } else {
            loadMore = false;
          }
          availableEmployeesCubit.update(
            data: availableEmployeesCubit.state.data!,
          );
        } else {
          if (availableEmployees.totalCount !=
              availableEmployees.model?.length) {
            loadMore = true;
          }
          availableEmployeesCubit.update(data: availableEmployees);
          getSkillsEmployee();
        }
      },
    );
    loading.hide;
  }

  getSkillsEmployee() async {
    final result = await _repo.getSkillsEmployee();
    result.fold((f) {}, (skills) {
      getSkillsEmployeeCubit.update(data: skills);
    });
  }

  applyFilter(BuildContext context) {
    indivEmployeeFilter.marriedType = getMarriedTypeCubit.state.data;
    indivEmployeeFilter.experienceTypes = getExperienceTypesCubit.state.data;
    indivEmployeeFilter.religionTypes = getReligionTypesCubit.state.data;
    indivEmployeeFilter.skills = skillsId;
    Navigator.pushNamed(
      context,
      RoutesManager.indiviFilteredEmployees,
      arguments: indivEmployeeFilter,
    );
  }

  resetItemFilter() {
    getMarriedTypeCubit.update(data: null);
    getExperienceTypesCubit.update(data: null);
    getReligionTypesCubit.update(data: null);
    skillsId =[];
    getSkillsEmployeeCubit.update(
      data: getSkillsEmployeeCubit.state.data,
    );
  }
}

enum MarriedType { married, notMarried }

enum ExperienceTypes { experience, withoutExperience }

enum ReligionTypes { muslim, notMuslim }
