import 'package:exp_intern_app/features/address/data/models/saved_addresses_response_model.dart';

abstract class AddressState {}

class AddressInitial extends AddressState {}

class AddressLoading extends AddressState {}

class GetSavedAddressesSuccess extends AddressState {
  final SavedAddressesResponseModel savedAddresses;

  GetSavedAddressesSuccess(this.savedAddresses);
}

class AddressError extends AddressState {
  final String message;

  AddressError(this.message);
}