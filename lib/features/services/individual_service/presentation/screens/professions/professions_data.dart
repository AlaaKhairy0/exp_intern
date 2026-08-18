import 'package:exp_intern_app/core/constants/services_types.dart';
import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/cubits/loading_cubit/loading_cubit.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/profession_model.dart';

import '../../../../../../core/di/injection.dart';
import '../../../domain/repo/individual_contract_repo.dart';

class ProfessionsData {
  final Loading loading = Loading();
  GenericCubit<List<ProfessionModel>> professionsCubit = GenericCubit();
  final IndividualContractRepo _repo = instance<IndividualContractRepo>();

  Future<void> initData() async {
    loading.show;
    final result = await _repo.getAvailableProfessions(
      serviceType: ServicesTypes.individualService.toString(),
    );
    loading.hide;
    result.fold((failure) {}, (professionsList) {
      professionsCubit.update(data: professionsList);
    });
  }
}
