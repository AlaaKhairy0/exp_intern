class NumberOfWorkersModel {
  final int? key;
  final String? value;

  NumberOfWorkersModel({this.key, this.value});

  factory NumberOfWorkersModel.fromJson(Map<String, dynamic> json) {
    return NumberOfWorkersModel(
      key: json['key'] as int?,
      value: json['value'] as String?,
    );
  }
}
