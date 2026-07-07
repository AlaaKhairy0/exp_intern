class NationalitiesModel {
  final String? image;
  final bool? hasPackage;
  final String? description;
  final String? key;
  final String? value;

  NationalitiesModel({
    this.image,
    this.hasPackage,
    this.description,
    this.key,
    this.value,
  });

  factory NationalitiesModel.fromJson(Map<String, dynamic> json) {
    return NationalitiesModel(
      image: json['image'],
      hasPackage: json['hasPackage'],
      description: json['description'],
      key: json['key'],
      value: json['value'],
    );
  }

}