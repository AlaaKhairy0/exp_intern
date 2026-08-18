class IndividualSuccessModel {
  final String? requestId;
  final String? paymentNote;
  final String? requestNumber;
  final num? finalPriceToPay;
  final num? deliveryCost;
  final num? priceBeforeDiscount;
  final num? finalPriceBeforeVat;
  final num? discount;
  final num? contractFinalPrice;
  final String? packageName;
  final String? resourceGroupName;
  final bool? allowToPay;
  final String? packageProperties;
  final String? paymentStoppedNote;

  IndividualSuccessModel({
    this.requestId,
    this.paymentNote,
    this.requestNumber,
    this.finalPriceToPay,
    this.deliveryCost,
    this.priceBeforeDiscount,
    this.finalPriceBeforeVat,
    this.discount,
    this.contractFinalPrice,
    this.packageName,
    this.resourceGroupName,
    this.allowToPay,
    this.packageProperties,
    this.paymentStoppedNote,
  });

  factory IndividualSuccessModel.fromJson(Map<String, dynamic> json) {
    return IndividualSuccessModel(
      requestId: json['requestId'] as String?,
      paymentNote: json['paymentNote'] as String?,
      requestNumber: json['requestNumber'] as String?,
      finalPriceToPay: json['finalPriceToPay'] as num?,
      deliveryCost: json['deliveryCost'] as num?,
      priceBeforeDiscount: json['priceBeforeDiscount'] as num?,
      finalPriceBeforeVat: json['finalPriceBeforeVat'] as num?,
      discount: json['discount'] as num?,
      contractFinalPrice: json['contractFinalPrice'] as num?,
      packageName: json['packageName'] as String?,
      resourceGroupName: json['resourceGroupName'] as String?,
      allowToPay: json['allowToPay'] as bool?,
      packageProperties: json['packageProperties'] as String?,
      paymentStoppedNote: json['paymentStoppedNote'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'requestId': requestId,
      'paymentNote': paymentNote,
      'requestNumber': requestNumber,
      'finalPriceToPay': finalPriceToPay,
      'deliveryCost': deliveryCost,
      'priceBeforeDiscount': priceBeforeDiscount,
      'finalPriceBeforeVat': finalPriceBeforeVat,
      'discount': discount,
      'contractFinalPrice': contractFinalPrice,
      'packageName': packageName,
      'resourceGroupName': resourceGroupName,
      'allowToPay': allowToPay,
      'packageProperties': packageProperties,
      'paymentStoppedNote': paymentStoppedNote,
    };
  }
}