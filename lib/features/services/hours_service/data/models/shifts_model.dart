class ShiftModel {
  final int? key;
  final String? value;
  final String? image;

  ShiftModel({
    this.key,
    this.value,
    this.image,
  });

  factory ShiftModel.fromJson(Map<String, dynamic> json) {
    return ShiftModel(
      key: json['key'] as int?,
      value: json['value'] as String?,
      image: json['image'] as String?,
    );
  }

}