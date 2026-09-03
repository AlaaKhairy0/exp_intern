part of 'updateitem_cubit.dart';

abstract class UpdateItemState extends Equatable {
  final bool? change;
  final Item? item;
  final String? errorText;

  const UpdateItemState({this.change, this.item, this.errorText});
}

class UpdateItemInitial extends UpdateItemState {
  const UpdateItemInitial(String? errorText)
      : super(change: false, item: null, errorText: errorText);
  @override
  List<Object?> get props => [change, item, errorText];
}

class UpdateItemUpdate extends UpdateItemState {
  const UpdateItemUpdate(bool change, Item? item,String? errorTxt) : super(change: change, item: item,errorText: errorTxt);
  @override
  List<Object?> get props => [change, item, errorText];
}

class UpdateItemError extends UpdateItemState {
  const UpdateItemError(bool change, Item? item, String? errorText)
      : super(change: change, item: item, errorText: errorText);
  @override
  List<Object?> get props => [change, item, errorText];
}
class UpdateItemRest extends UpdateItemState {
  const UpdateItemRest(bool change, String? errorText)
      : super(change: change, item:null, errorText: errorText);
  @override
  List<Object?> get props => [change, null, errorText];
}
