import 'address_details_model.dart';

class SavedAddressesResponseModel {
  final AddressDetailModel? mainLocations;
  final List<AddressDetailModel>? subLocation;

  SavedAddressesResponseModel({
    this.mainLocations,
    this.subLocation,
  });

  factory SavedAddressesResponseModel.fromJson(Map<String, dynamic> json) {
    return SavedAddressesResponseModel(
      mainLocations: json['mainLocations'] != null
          ? AddressDetailModel.fromJson(json['mainLocations'])
          : null,
      subLocation: json['subLocation'] != null
          ? List<AddressDetailModel>.from(
        json['subLocation'].map((x) => AddressDetailModel.fromJson(x)),
      )
          : null,
    );
  }
}