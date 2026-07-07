class ContractDurationModel {
  final int? key;
  final String? value;

  ContractDurationModel({
    this.key,
    this.value,
  });

  factory ContractDurationModel.fromJson(Map<String, dynamic> json) {
    return ContractDurationModel(
      key: json['key'] as int?,
      value: json['value'] as String?,
    );
  }
}