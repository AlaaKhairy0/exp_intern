
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../selectitems_cubit/model/items.dart';


part 'updateitem_state.dart';

class UpdateItemCubit extends Cubit<UpdateItemState> {
  final String? errorText;

  UpdateItemCubit({
    this.errorText,
  }) : super(UpdateItemInitial(errorText));

  initErrorMessage(String errortxt) {
    emit(UpdateItemUpdate(!state.change!, state.item, errortxt));
  }

  updateItem(Item item) {
    emit(UpdateItemUpdate(!state.change!, item,state.errorText));
  }

  error() {
    emit(UpdateItemError(!state.change!, state.item, state.errorText));
  }
  rest() {

    emit(UpdateItemRest(!state.change!, state.errorText));
  }
}
