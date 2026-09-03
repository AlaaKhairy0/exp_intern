// ignore_for_file: unnecessary_null_in_if_null_operators, prefer_null_aware_operators

import 'dart:convert';

class IndivPackageDetails {
  IndivPackageDetails({
    this.employeeDetails,
    this.packageDetails,
    this.packageDisplayProperties,
  });

  EmployeeDetails? employeeDetails;
  PackageDetails? packageDetails;
  String? packageDisplayProperties;

  factory IndivPackageDetails.fromJson(Map<String, dynamic> json) => IndivPackageDetails(
    employeeDetails: json["employeeDetails"] == null ? null : EmployeeDetails.fromJson(json["employeeDetails"]),
    packageDetails: json["packageDetails"] == null ? null : PackageDetails.fromJson(json["packageDetails"]),
    packageDisplayProperties: json["packageDisplayProperties"] == null
        ? null
        : json["packageDisplayProperties"].toString().replaceAll("'", '"'),  );

  Map<String, dynamic> toJson() => {
    "employeeDetails": employeeDetails == null ? null : employeeDetails!.toJson(),
    "packageDetails": packageDetails == null ? null : packageDetails!.toJson(),
    "packageProperties":
    packageDisplayProperties ?? null,
  };

  Map<String, dynamic>? get parsedPackageProperties {
    if (packageDisplayProperties == null || packageDisplayProperties!.isEmpty) {
      return null;
    }
    try {
      final formattedJson = packageDisplayProperties!.replaceAll("'", '"');
      return jsonDecode(formattedJson) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

}

class EmployeeDetails {
  EmployeeDetails({
    this.employeeName,
    this.employeeProfesiion,
    this.employeeNationality,
  });

  String? employeeName;
  String? employeeProfesiion;
  String? employeeNationality;

  factory EmployeeDetails.fromJson(Map<String, dynamic> json) => EmployeeDetails(
    employeeName: json["employeeName"] ?? '',
    employeeProfesiion: json["employeeProfesiion"] ?? '',
    employeeNationality: json["employeeNationality"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "employeeName": employeeName ?? null,
    "employeeProfesiion": employeeProfesiion ?? null,
    "employeeNationality": employeeNationality ?? null,
  };
}
class PackageDetails {
  PackageDetails({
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
    this.prePaid,
    this.nonSaudiInsurance,
    this.sanadAmount,
    this.periodinDaiys,
    this.orderPackage,
    this.vatRate,
    this.professionForGender,
    this.managementFee,
    this.stateCode,
    this.contractAmount,
    this.finalPrice,
    this.displayFor,
    this.packagePrice,
    this.discount,
    this.packagePriceAfterDiscount,
    this.vatAmount,
    this.finalPackagePrice,
    this.amountInsurance,
    this.advancedAmount,
    this.advancedAmountAfterVat,
    this.monthlyPaidAmount,
    this.activationAmount,
    this.vatAmountOfActivation,
    this.activatioAmountAfterVat,
    this.finalPriceBeforeVat,
    this.vatAmountOfFinalPrice,
    this.finalPriceToPay,
    this.deliveryCost,
    this.finalPriceWithVat,
  });

  String? id;
  String? name;
  String? packageDisplayName;

  String? resourceGroupId;
  String? resourceGroupName;
  String? professionGroupId;
  String? professionGroupName;
  dynamic priceType;
  dynamic deliveryCost;
  dynamic managementFee;
  dynamic contractMonths;
  dynamic periodAmount;
  dynamic periodAsMonth;
  dynamic prePaid;
  dynamic nonSaudiInsurance;
  dynamic sanadAmount;
  dynamic periodinDaiys;
  dynamic orderPackage;
  dynamic vatRate;
  dynamic professionForGender;
  dynamic stateCode;
  dynamic contractAmount;
  dynamic finalPrice;
  dynamic displayFor;
  dynamic packagePrice;
  dynamic discount;
  dynamic packagePriceAfterDiscount;
  dynamic vatAmount;
  dynamic finalPackagePrice;
  dynamic amountInsurance;
  dynamic advancedAmount;
  dynamic advancedAmountAfterVat;
  dynamic monthlyPaidAmount;
  dynamic activationAmount;
  dynamic vatAmountOfActivation;
  dynamic activatioAmountAfterVat;
  dynamic finalPriceBeforeVat;
  dynamic vatAmountOfFinalPrice;
  dynamic finalPriceToPay;
  dynamic finalPriceWithVat;

  factory PackageDetails.fromJson(Map<String, dynamic> json) {

    return PackageDetails(
      id: json["id"] ?? null,

      name: json["name"] ?? null,
      packageDisplayName: json["packageDisplayName"],

      resourceGroupId: json["resourceGroupId"] ?? null,
      resourceGroupName: json["resourceGroupName"] ?? null,
      professionGroupId: json["professionGroupId"] ?? null,
      professionGroupName: json["professionGroupName"] ?? null,
      priceType: json["priceType"] ?? null,
      contractMonths: json["contractMonths"] ?? null,
      periodAmount: json["periodAmount"] == null ? null : json["periodAmount"].toDouble(),
      periodAsMonth: json["periodAsMonth"] ?? null,
      prePaid: json["prePaid"] ?? null,
      nonSaudiInsurance: json["nonSaudiInsurance"] == null ? null : json["nonSaudiInsurance"].toDouble(),
      sanadAmount: json["sanadAmount"] ?? null,
      periodinDaiys: json["periodinDaiys"] ?? null,
      orderPackage: json["orderPackage"],
      vatRate: json["vatRate"] == null ? null : json["vatRate"].toDouble(),
      professionForGender: json["professionForGender"],
      stateCode: json["stateCode"] ?? null,
      contractAmount: json["contractAmount"] == null ? null : json["contractAmount"].toDouble(),
      finalPrice: json["finalPrice"],
      displayFor: json["displayFor"] ?? null,
      packagePrice: json["packagePrice"] == null ? null : json["packagePrice"].toDouble(),
      discount: json["discount"] ?? 0.0,
      packagePriceAfterDiscount: json["packagePriceAfterDiscount"] == null ? null : json["packagePriceAfterDiscount"].toDouble(),
      vatAmount: json["vatAmount"] == null ? null : json["vatAmount"].toDouble(),
      finalPackagePrice: json["finalPackagePrice"] == null ? null : json["finalPackagePrice"].toDouble(),
      amountInsurance: json["amountInsurance"] ?? null,
      advancedAmount: json["advancedAmount"] ?? null,
      advancedAmountAfterVat: json["advancedAmountAfterVat"] == null ? null : json["advancedAmountAfterVat"].toDouble(),
      monthlyPaidAmount: json["monthlyPaidAmount"] == null ? null : json["monthlyPaidAmount"].toDouble(),
      activationAmount: json["activationAmount"],
      vatAmountOfActivation: json["vatAmountOfActivation"],
      activatioAmountAfterVat: json["activatioAmountAfterVat"],
      finalPriceBeforeVat: json["finalPriceBeforeVat"] == null ? null : json["finalPriceBeforeVat"].toDouble(),
      vatAmountOfFinalPrice: json["vatAmountOfFinalPrice"] == null ? null : json["vatAmountOfFinalPrice"].toDouble(),
      finalPriceToPay: json["finalPriceToPay"] == null ? null : json["finalPriceToPay"].toDouble(),
      deliveryCost: json["deliveryCost"] ?? null,
      managementFee: json["managementFee"] ?? null,
      finalPriceWithVat: json["finalPriceWithVat"] ?? null,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id ?? null,
    "name": name ?? null,
    "packageDisplayName": packageDisplayName,

    "resourceGroupId": resourceGroupId ?? null,
    "resourceGroupName": resourceGroupName ?? null,
    "professionGroupId": professionGroupId ?? null,
    "professionGroupName": professionGroupName ?? null,
    "priceType": priceType ?? null,
    "contractMonths": contractMonths ?? null,
    "periodAmount": periodAmount ?? null,
    "periodAsMonth": periodAsMonth ?? null,
    "prePaid": prePaid ?? null,
    "nonSaudiInsurance": nonSaudiInsurance ?? null,
    "sanadAmount": sanadAmount ?? null,
    "periodinDaiys": periodinDaiys ?? null,
    "orderPackage": orderPackage,
    "vatRate": vatRate ?? null,
    "professionForGender": professionForGender,
    "stateCode": stateCode ?? null,
    "contractAmount": contractAmount ?? null,
    "finalPrice": finalPrice,
    "displayFor": displayFor ?? null,
    "packagePrice": packagePrice ?? null,
    "discount": discount ?? null,
    "packagePriceAfterDiscount": packagePriceAfterDiscount ?? null,
    "vatAmount": vatAmount ?? null,
    "finalPackagePrice": finalPackagePrice ?? null,
    "amountInsurance": amountInsurance ?? null,
    "advancedAmount": advancedAmount ?? null,
    "advancedAmountAfterVat": advancedAmountAfterVat ?? null,
    "monthlyPaidAmount": monthlyPaidAmount ?? null,
    "activationAmount": activationAmount,
    "vatAmountOfActivation": vatAmountOfActivation,
    "activatioAmountAfterVat": activatioAmountAfterVat,
    "finalPriceBeforeVat": finalPriceBeforeVat ?? null,
    "vatAmountOfFinalPrice": vatAmountOfFinalPrice ?? null,
    "finalPriceToPay": finalPriceToPay ?? null,
    "deliveryCost": deliveryCost ?? null,
    "managementFee": managementFee ?? null,
    "finalPriceWithVat": finalPriceWithVat ?? null,
  };
}