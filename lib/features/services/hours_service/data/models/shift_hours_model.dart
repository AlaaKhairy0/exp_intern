class ShiftHoursModel {
  final int? key;
  final String? value;

  ShiftHoursModel({this.key, this.value});

  factory ShiftHoursModel.fromJson(Map<String, dynamic> json) {
    return ShiftHoursModel(
      key: json['key'] as int?,
      value: json['value'] as String?,
    );
  }
}
