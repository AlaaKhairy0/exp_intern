import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/cubits/loading_cubit/loading_cubit.dart';
import 'package:exp_intern_app/core/di/injection.dart';
import 'package:exp_intern_app/features/services/hours_service/domain/repo/hourly_contract_repo.dart';

import '../../../data/models/hourly_contarct_success_model.dart';

class ContractSuccessData {
  Loading loading = Loading();
  final HourlyContractRepo _repo = instance<HourlyContractRepo>();
  GenericCubit<ContractSuccessModel> contractSuccessCubit = GenericCubit();

  Future<void> initData() async {
    loading.show;
    final successData = await _repo.getHourlyContractSuccess();
    if (successData != null) {
      contractSuccessCubit.update(data: successData);
    }
    loading.hide;
  }
}
