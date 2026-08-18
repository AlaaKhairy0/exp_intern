import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/cubits/loading_cubit/loading_cubit.dart';
import 'package:exp_intern_app/core/di/injection.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/indiviual_sucess_model.dart';
import 'package:exp_intern_app/features/services/individual_service/domain/repo/individual_contract_repo.dart';

class ContractSuccessData{
  Loading loading = Loading();
  final IndividualContractRepo _repo = instance<IndividualContractRepo>();
  GenericCubit<IndividualSuccessModel> contractSuccessCubit = GenericCubit();
  Future<void> initData() async {
    loading.show;
    final result = await _repo.getIndividualSuccess();
    result.fold((f){}, (success){
      contractSuccessCubit.update(data: success);
    });
    loading.hide;
  }
}