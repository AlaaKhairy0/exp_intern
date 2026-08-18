import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/cubits/loading_cubit/loading_cubit.dart';
import 'package:exp_intern_app/core/di/injection.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Indiv_employee_item.dart';
import 'package:exp_intern_app/features/services/individual_service/domain/repo/individual_contract_repo.dart';
import '../../../data/models/indiv_employee_filtter.dart';

class FilteredEmployeesData {
  Loading loading = Loading();
  int pageNumber = 0;

  bool loadMore = false;

  int pageSize = 10;
  final IndividualContractRepo _repo = instance<IndividualContractRepo>();
  GenericCubit<EmployeeItem> filteredEmployeesCubit = GenericCubit();

  initData([IndivEmployeeFilter? filter]) async {
    pageNumber++;
    loading.show;
    IndivEmployeeFilter? indivEmployeeFilter = filter ;
    if (indivEmployeeFilter == null) {
      pageNumber--;
      loading.hide;
      return;
    }
    final response = await _repo.filteredEmployees(
      pageSize: pageSize,
      pageNum: pageNumber,
      filterCriteria: indivEmployeeFilter,
    );
    response.fold(
      (f) {
        pageNumber--;
      },
      (filteredEmployees) {
        if (pageNumber > 1) {
          filteredEmployeesCubit.state.data?.model?.addAll(
            filteredEmployees.model as List<EmployeeInfo>,
          );
          if (filteredEmployees.totalCount !=
              filteredEmployeesCubit.state.data?.model?.length) {
            loadMore = true;
          } else {
            loadMore = false;
          }
          filteredEmployeesCubit.update(
            data: filteredEmployeesCubit.state.data!,
          );
        } else {
          if (filteredEmployees.totalCount != filteredEmployees.model?.length) {
            loadMore = true;
          }
          filteredEmployeesCubit.update(data: filteredEmployees);
        }
      },
    );
    loading.hide;
  }
}
