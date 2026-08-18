class IndividualPackagesModel {
  final List<IndividualPackageModel> packages;
  final String? packageProperties;
  final String? promotionDescription;

  IndividualPackagesModel({
    required this.packages,
    this.packageProperties,
    this.promotionDescription,
  });

  factory IndividualPackagesModel.fromJson(Map<String, dynamic> json) {
    return IndividualPackagesModel(
      packages: json['packages'] != null
          ? List<IndividualPackageModel>.from(
        (json['packages'] as List).map(
              (x) => IndividualPackageModel.fromJson(x as Map<String, dynamic>),
        ),
      )
          : [],
      packageProperties: json['packageProperties'],
      promotionDescription: json['promotionDescription'],
    );
  }
}

class IndividualPackageModel {
  final String? id;
  final String? name;
  final String? packageDisplayName;
  final String? resourceGroupId;
  final String? resourceGroupName;
  final String? professionGroupId;
  final String? professionGroupName;
  final int? priceType;
  final int? contractMonths;
  final num? periodAmount;
  final int? periodAsMonth;
  final String? periodinDaiys;
  final num? vatRate;
  final num? contractAmount;
  final num? packagePrice;
  final num? discount;
  final num? discountPercent;
  final num? vatAmount;
  final num? finalPackagePrice;
  final num? finalPriceBeforeVat;
  final num? vatAmountOfFinalPrice;
  final num? finalPriceWithVat;
  final num? finalPriceToPay;
  final num? packagePriceWithVat;
  final num? monthlyPaidAmount;

  IndividualPackageModel({
    this.id,
    this.name,
    this.packageDisplayName,
    this.resourceGroupId,
    this.resourceGroupName,
    this.professionGroupId,
    this.professionGroupName,
    this.priceType,
    this.contractMonths,
    this.periodAmount,
    this.periodAsMonth,
    this.periodinDaiys,
    this.vatRate,
    this.contractAmount,
    this.packagePrice,
    this.discount,
    this.discountPercent,
    this.vatAmount,
    this.finalPackagePrice,
    this.finalPriceBeforeVat,
    this.vatAmountOfFinalPrice,
    this.finalPriceWithVat,
    this.finalPriceToPay,
    this.packagePriceWithVat,
    this.monthlyPaidAmount,
  });

  factory IndividualPackageModel.fromJson(Map<String, dynamic> json) {
    return IndividualPackageModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      packageDisplayName: json['packageDisplayName'] as String?,
      resourceGroupId: json['resourceGroupId'] as String?,
      resourceGroupName: json['resourceGroupName'] as String?,
      professionGroupId: json['professionGroupId'] as String?,
      professionGroupName: json['professionGroupName'] as String?,
      priceType: (json['priceType'] as num?)?.toInt(),
      contractMonths: (json['contractMonths'] as num?)?.toInt(),
      periodAmount: json['periodAmount'] as num?,
      periodAsMonth: (json['periodAsMonth'] as num?)?.toInt(),
      periodinDaiys: json['periodinDaiys'] as String?,
      vatRate: json['vatRate'] as num?,
      contractAmount: json['contractAmount'] as num?,
      packagePrice: json['packagePrice'] as num?,
      discount: json['discount'] as num?,
      discountPercent: json['discountPercent'] as num?,
      vatAmount: json['vatAmount'] as num?,
      finalPackagePrice: json['finalPackagePrice'] as num?,
      finalPriceBeforeVat: json['finalPriceBeforeVat'] as num?,
      vatAmountOfFinalPrice: json['vatAmountOfFinalPrice'] as num?,
      finalPriceWithVat: json['finalPriceWithVat'] as num?,
      finalPriceToPay: json['finalPriceToPay'] as num?,
      packagePriceWithVat: json['packagePriceWithVat'] as num?,
      monthlyPaidAmount: json['monthlyPaidAmount'] as num?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'packageDisplayName': packageDisplayName,
      'resourceGroupId': resourceGroupId,
      'resourceGroupName': resourceGroupName,
      'professionGroupId': professionGroupId,
      'professionGroupName': professionGroupName,
      'priceType': priceType,
      'contractMonths': contractMonths,
      'periodAmount': periodAmount,
      'periodAsMonth': periodAsMonth,
      'periodinDaiys': periodinDaiys,
      'vatRate': vatRate,
      'contractAmount': contractAmount,
      'packagePrice': packagePrice,
      'discount': discount,
      'discountPercent': discountPercent,
      'vatAmount': vatAmount,
      'finalPackagePrice': finalPackagePrice,
      'finalPriceBeforeVat': finalPriceBeforeVat,
      'vatAmountOfFinalPrice': vatAmountOfFinalPrice,
      'finalPriceWithVat': finalPriceWithVat,
      'finalPriceToPay': finalPriceToPay,
      'packagePriceWithVat': packagePriceWithVat,
      'monthlyPaidAmount': monthlyPaidAmount,
    };
  }
}