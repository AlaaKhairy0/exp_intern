import '../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../../core/cubits/loading_cubit/loading_cubit.dart';
import '../../../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../../../core/cubits/selectitems_cubit/selectitems_cubit.dart';
import '../../../../../../core/di/injection.dart';
import '../../../domain/repo/individual_contract_repo.dart';

class NationalitiesData{
  final Loading loading = Loading();
  List<Item>? resourceGroupList = [];
  final GenericCubit<List<Item>> resourceGroupCubit = GenericCubit(data: []);
  final IndividualContractRepo _repo = instance<IndividualContractRepo>();

  Future<void> initData() async {
    loading.show;
    final resourceGroupResult = await _repo.getAvailableResourceGroup();

    if (resourceGroupResult != null) {
      resourceGroupList = resourceGroupResult;
      resourceGroupCubit.update(data: resourceGroupResult);
    }
    loading.hide;
  }
}