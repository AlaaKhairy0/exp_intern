import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/cubits/loading_cubit/loading_cubit.dart';
import 'package:exp_intern_app/core/di/injection.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Individual_package_details.dart';
import 'package:exp_intern_app/features/services/individual_service/domain/repo/individual_contract_repo.dart';

class ContractDetailsData {
  final Loading loading = Loading();
  final IndividualContractRepo _repo = instance<IndividualContractRepo>();
  GenericCubit<IndivPackageDetails> contractDetailsCubit = GenericCubit();

  Future<void> initData() async {
    loading.show;
    final result = await _repo.getContractDetails();
    result.fold((failure) {}, (contractDetails) {
      contractDetailsCubit.update(data: contractDetails);
    });
    loading.hide;
  }
}
