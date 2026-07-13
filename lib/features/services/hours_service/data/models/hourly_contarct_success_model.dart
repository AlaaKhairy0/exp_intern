class ContractSuccessModel {
  final String? id;
  final String? contractNo;
  final String? finalPrice;
  final String? paymentNote;
  final bool? canPay;
  final String? contactName;

  const ContractSuccessModel({
    this.id,
    this.contractNo,
    this.finalPrice,
    this.paymentNote,
    this.canPay,
    this.contactName,
  });

  factory ContractSuccessModel.fromJson(Map<String, dynamic> json) {
    return ContractSuccessModel(
      id: json['id'] as String?,
      contractNo: json['contractNo'] as String?,
      finalPrice: json['finalPrice'] as String?,
      paymentNote: json['paymentNote'] as String?,
      canPay: json['canPay'] as bool?,
      contactName: json['contactName'] as String?,
    );
  }

  ContractSuccessModel copyWith({
    String? id,
    String? contractNo,
    String? finalPrice,
    String? paymentNote,
    bool? canPay,
    String? contactName,
  }) {
    return ContractSuccessModel(
      id: id ?? this.id,
      contractNo: contractNo ?? this.contractNo,
      finalPrice: finalPrice ?? this.finalPrice,
      paymentNote: paymentNote ?? this.paymentNote,
      canPay: canPay ?? this.canPay,
      contactName: contactName ?? this.contactName,
    );
  }
}