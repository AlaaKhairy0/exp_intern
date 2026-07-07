class NumberOfVisitsModel {
  final int? key;
  final String? value;

  NumberOfVisitsModel({
    this.key,
    this.value,
  });

  factory NumberOfVisitsModel.fromJson(Map<String, dynamic> json) {
    return NumberOfVisitsModel(
      key: json['key'] as int?,
      value: json['value'] as String?,
    );
  }

}