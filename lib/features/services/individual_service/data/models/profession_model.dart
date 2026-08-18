class ProfessionModel {
  final String? image;
  final bool? hasPackage;
  final String? description;
  final String? key;
  final String? value;

  ProfessionModel({
    this.image,
    this.hasPackage,
    this.description,
    this.key,
    this.value,
  });

  factory ProfessionModel.fromJson(Map<String, dynamic> json) {
    return ProfessionModel(
      image: json['image'] as String?,
      hasPackage: json['hasPackage'] as bool?,
      description: json['description'] as String?,
      key: json['key'] as String?,
      value: json['value'] as String?,
    );
  }

}