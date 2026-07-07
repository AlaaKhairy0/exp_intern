class AddressDetailModel {
  final String? id;
  final String? displayValue;
  final int? houseType;
  final String? apartmentNumber;
  final String? houseNumber;
  final String? cityId;
  final int? type;
  final String? cityName;
  final String? districtName;
  final String? districtId;
  final int? floorNo;
  final bool? availableForHourly;
  final bool? availableForIndividual;
  final String? availabilityMessage;
  final String? latitude;
  final String? longitude;
  final String? addressNotes;

  AddressDetailModel({
    this.id,
    this.displayValue,
    this.houseType,
    this.apartmentNumber,
    this.houseNumber,
    this.cityId,
    this.type,
    this.cityName,
    this.districtName,
    this.districtId,
    this.floorNo,
    this.availableForHourly,
    this.availableForIndividual,
    this.availabilityMessage,
    this.latitude,
    this.longitude,
    this.addressNotes,
  });

  factory AddressDetailModel.fromJson(Map<String, dynamic> json) {
    return AddressDetailModel(
      id: json['id'],
      displayValue: json['displayValue'],
      houseType: json['houseType'],
      apartmentNumber: json['apartmentNumber']?.toString(),
      houseNumber: json['houseNumber']?.toString(),
      cityId: json['cityId'],
      type: json['type'],
      cityName: json['cityName'],
      districtName: json['districtName'],
      districtId: json['districtId'],
      floorNo: json['floorNo'],
      availableForHourly: json['availableForHourly'],
      availableForIndividual: json['availableForIndividual'],
      availabilityMessage: json['availabilityMessage'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      addressNotes: json['addressNotes'],
    );
  }
}