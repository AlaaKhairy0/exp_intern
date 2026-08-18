part of 'selectitems_cubit.dart';

abstract class SelectitemsState extends Equatable {
  final List<Item>? items;
  final Item? selectedItems;
  final bool? change;
  final String? searchWord;
  final List<Item>? searchItemsList;
  final String? errorText;
  const SelectitemsState(
      {this.items,
      this.selectedItems,
      this.change,
      this.searchWord,
      this.searchItemsList,
      this.errorText});
}

class SelectItemsLoad extends SelectitemsState {
  const SelectItemsLoad(
      bool change, List<Item>? items, Item? selecteditem, String? errorText)
      : super(
            items: items,
            searchItemsList: items,
            selectedItems: selecteditem,
            change: change,
            errorText: errorText);
  @override
  List<Object?> get props =>
      [items, selectedItems, change, searchWord, searchItemsList, errorText];
}

class SelectItemsError extends SelectitemsState {
  const SelectItemsError(
      bool change, List<Item>? items, Item? selectedItem, String? errorText)
      : super(
            items: items,
            searchItemsList: items,
            selectedItems: selectedItem,
            change: change,
            errorText: errorText);
  @override
  List<Object?> get props =>
      [items, selectedItems, change, searchWord, searchItemsList, errorText];
}
class SelectItemsInitError extends SelectitemsState {
  const SelectItemsInitError(
      bool change, List<Item> items, Item selectedItem, String errorText)
      : super(
            items: items,
            searchItemsList: items,
            selectedItems: selectedItem,
            change: change,
            errorText: errorText);
  @override
  List<Object?> get props =>
      [items, selectedItems, change, searchWord, searchItemsList, errorText];
}

class SelectItemsInitial extends SelectitemsState {
  SelectItemsInitial(String? errorText)
      : super(
            items: [],
            selectedItems: null,
            change: false,
            searchItemsList: [],
            searchWord: null,
            errorText: errorText);
  @override
  List<Object?> get props =>
      [items, selectedItems, change, searchWord, searchItemsList, errorText];
}

class SelectItemsSearch extends SelectitemsState {
  const SelectItemsSearch(bool change, List<Item>? items, Item? selectedItems,
      List<Item>? searchItemsList, String? searchWord,String? errorText)
      : super(
            items: items,
            selectedItems: selectedItems,
            change: change,
            searchItemsList: searchItemsList,
            searchWord: searchWord,errorText: errorText);
  @override
  List<Object?> get props =>
      [items, selectedItems, change, searchWord, searchItemsList, errorText];
}
