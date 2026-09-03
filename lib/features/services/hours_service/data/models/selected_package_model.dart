class SelectedPackageModel {
  final String? selectedHourlyPricingId;
  final String? displayName;
  final String? serviceId;
  final String? resourceGroupId;
  final String? resourceGroupName;
  final int? employeeNumber;
  final String? employeeNumberName;
  final int? hoursNumber;
  final int? weeklyVisits;
  final String? weeklyVisitName;
  final int? contractDuration;
  final String? contractDurationName;
  final int? visitShift;
  final String? visitShiftName;
  final String? timeSlotId;
  final String? timeSlotDisplayName;
  final String? promotionCodeId;
  final String? promotionCode;
  final String? promotionCodeDescription;
  final num? oneVisitPrice;
  final int? totalVisits;
  final int? visitHours;
  final bool? isAvailable;
  final num? packagePrice;
  final num? totalPriceWithVatBeforePromotion;
  final num? packagePercentDiscount;
  final num? packageDiscountAmount;
  final num? packagePriceAfterPackageDiscount;
  final num? promotionTotalDiscountAmount;
  final num? promotionTotalDiscountPercent;
  final num? totalDiscountPercent;
  final num? totalDiscountAmount;
  final num? priceAfterTotalDiscount;
  final int? freeVisitsCount;
  final String? promotionEndDate;
  final PromotionStateModel? promotionState;
  final num? vatRate;
  final num? vatAmount;
  final num? finalPrice;
  final List<PromotionOfferModel>? promotionOfferList;
  dynamic totalPromotionDiscountAmount;
  dynamic packagePriceAfterPackageDiscountWithVat;
  bool? state;

  SelectedPackageModel({
    this.selectedHourlyPricingId,
    this.displayName,
    this.serviceId,
    this.resourceGroupId,
    this.resourceGroupName,
    this.employeeNumber,
    this.employeeNumberName,
    this.hoursNumber,
    this.weeklyVisits,
    this.weeklyVisitName,
    this.contractDuration,
    this.contractDurationName,
    this.visitShift,
    this.visitShiftName,
    this.timeSlotId,
    this.timeSlotDisplayName,
    this.promotionCodeId,
    this.promotionCode,
    this.promotionCodeDescription,
    this.oneVisitPrice,
    this.totalVisits,
    this.visitHours,
    this.isAvailable,
    this.packagePrice,
    this.totalPriceWithVatBeforePromotion,
    this.packagePercentDiscount,
    this.packageDiscountAmount,
    this.packagePriceAfterPackageDiscount,
    this.promotionTotalDiscountAmount,
    this.promotionTotalDiscountPercent,
    this.totalDiscountPercent,
    this.totalDiscountAmount,
    this.priceAfterTotalDiscount,
    this.freeVisitsCount,
    this.promotionEndDate,
    this.promotionState,
    this.vatRate,
    this.vatAmount,
    this.finalPrice,
    this.promotionOfferList,
    this.totalPromotionDiscountAmount,
    this.packagePriceAfterPackageDiscountWithVat,
    this.state = false,
  });

  factory SelectedPackageModel.fromJson(Map<String, dynamic> json) {
    return SelectedPackageModel(
      selectedHourlyPricingId: json['selectedHourlyPricingId'],
      displayName: json['displayName'] ?? json['packageDisplayName'],
      serviceId: json['serviceId'] as String?,
      resourceGroupId: json['resourceGroupId'],
      resourceGroupName: json['resourceGroupName'],
      employeeNumber: json['employeeNumber'],
      employeeNumberName: json['employeeNumberName'],
      hoursNumber: json['hoursNumber'],
      weeklyVisits: json['weeklyVisits'],
      weeklyVisitName: json['weeklyVisitName'],
      contractDuration: json['contractDuration'],
      contractDurationName: json['contractDurationName'],
      visitShift: json['visitShift'],
      visitShiftName: json['visitShiftName'],
      timeSlotId: json['timeSlotId'],
      timeSlotDisplayName: json['timeSlotDisplayName'],
      promotionCodeId: json['promotionCodeId'],
      promotionCode: json['promotionCode'],
      promotionCodeDescription: json['promotionCodeDescription'],
      oneVisitPrice: json['oneVisitPrice'],
      totalVisits: json['totalVisits'],
      visitHours: json['visitHours'],
      isAvailable: json['isAvaliable'],
      packagePrice: json['packagePrice'],
      totalPriceWithVatBeforePromotion:
          json['totalPriceWithVatBeforePromotion'],
      packagePercentDiscount: json['packagePercentDiscount'],
      packageDiscountAmount: json['packageDiscountAmount'],
      packagePriceAfterPackageDiscount:
          json['packagePriceAfterPackageDiscount'],
      promotionTotalDiscountAmount: json['promotionTotalDiscountAmount'],
      promotionTotalDiscountPercent: json['promotionTotalDiscountPercent'],
      totalDiscountPercent: json['totalDiscountPercent'],
      totalDiscountAmount: json['totalDiscountAmount'],
      priceAfterTotalDiscount: json['priceAfterTotalDiscount'],
      freeVisitsCount: json['freeVisitsCount'],
      promotionEndDate: json['promotionEndDate'],
      promotionState: json['promotionState'] != null
          ? PromotionStateModel.fromJson(json['promotionState'])
          : null,
      vatRate: json['vatRate'],
      vatAmount: json['vatAmount'],
      finalPrice: json['finalPrice'],
      promotionOfferList: json['promotionOfferList'] != null
          ? List<PromotionOfferModel>.from(
              json['promotionOfferList'].map(
                (x) => PromotionOfferModel.fromJson(x),
              ),
            )
          : null,
      totalPromotionDiscountAmount: json["totalPromotionDiscountAmount"] ?? 0,
      packagePriceAfterPackageDiscountWithVat: json["packagePriceAfterPackageDiscountWithVat"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'selectedHourlyPricingId': selectedHourlyPricingId,
      'displayName': displayName,
      'serviceId': serviceId,
      'resourceGroupId': resourceGroupId,
      'resourceGroupName': resourceGroupName,
      'employeeNumber': employeeNumber,
      'employeeNumberName': employeeNumberName,
      'hoursNumber': hoursNumber,
      'weeklyVisits': weeklyVisits,
      'weeklyVisitName': weeklyVisitName,
      'contractDuration': contractDuration,
      'contractDurationName': contractDurationName,
      'visitShift': visitShift,
      'visitShiftName': visitShiftName,
      'timeSlotId': timeSlotId,
      'timeSlotDisplayName': timeSlotDisplayName,
      'promotionCodeId': promotionCodeId,
      'promotionCode': promotionCode,
      'promotionCodeDescription': promotionCodeDescription,
      'oneVisitPrice': oneVisitPrice,
      'totalVisits': totalVisits,
      'visitHours': visitHours,
      'isAvaliable': isAvailable,
      'packagePrice': packagePrice,
      'totalPriceWithVatBeforePromotion': totalPriceWithVatBeforePromotion,
      'packagePercentDiscount': packagePercentDiscount,
      'packageDiscountAmount': packageDiscountAmount,
      'packagePriceAfterPackageDiscount': packagePriceAfterPackageDiscount,
      'promotionTotalDiscountAmount': promotionTotalDiscountAmount,
      'promotionTotalDiscountPercent': promotionTotalDiscountPercent,
      'totalDiscountPercent': totalDiscountPercent,
      'totalDiscountAmount': totalDiscountAmount,
      'priceAfterTotalDiscount': priceAfterTotalDiscount,
      'freeVisitsCount': freeVisitsCount,
      'promotionEndDate': promotionEndDate,
      'vatRate': vatRate,
      'vatAmount': vatAmount,
      'finalPrice': finalPrice,
      'promotionState': promotionState?.promotionName,
      "totalPromotionDiscountAmount": totalPromotionDiscountAmount,
      "packagePriceAfterPackageDiscountWithVat":
      packagePriceAfterPackageDiscountWithVat,
    };
  }
}

class PromotionStateModel {
  final String? promotionName;
  final int? promotionStatus;
  final String? promotionValidationDescription;

  PromotionStateModel({
    this.promotionName,
    this.promotionStatus,
    this.promotionValidationDescription,
  });

  factory PromotionStateModel.fromJson(Map<String, dynamic> json) {
    return PromotionStateModel(
      promotionName: json['promotionName'],
      promotionStatus: json['promotionStatus'],
      promotionValidationDescription: json['promotionValidationDescription'],
    );
  }
}

class PromotionOfferModel {
  final int? promotionOfferType;
  final String? promotionDescription;

  PromotionOfferModel({this.promotionOfferType, this.promotionDescription});

  factory PromotionOfferModel.fromJson(Map<String, dynamic> json) {
    return PromotionOfferModel(
      promotionOfferType: json['promotionOfferType'],
      promotionDescription: json['promotionDescription'],
    );
  }
}
