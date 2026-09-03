
import '../cubits/selectitems_cubit/selectitems_cubit.dart';
import '../cubits/updateitem_cubit/updateitem_cubit.dart';

class SelectItemValidator {
  static bool validationfunction(
      {List<SelectitemsCubit> selectitemsCubitList = const [],
      List<UpdateItemCubit> updateitemCubitList = const []}) {
    int count = 0;

    for (var item in selectitemsCubitList) {
      if (item.state.selectedItems == null) {
        item.error();
        count = count + 1;
      }
    }

    for (var item in updateitemCubitList) {
      if (item.state.item == null) {
        item.error();
        count = count + 1;
      }
    }
    return count > 0 ? false : true;
  }
}
