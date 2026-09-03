class SelectPackageHourlyPost {
  SelectPackageHourlyPost({
    this.hourlyPricingId,
    this.resourceGroupId,
    this.serviceId,
    this.contractDuration,
    this.hoursCount,
    this.empcount,
    this.weeklyvisits,
    this.visitShift,
    this.promotionCode,
    this.days,
    this.startDate,
    this.extraVisits,
    this.isQuestionerDone,
    this.newShiftEndDate,
    this.newShiftStartDate,
    this.contactPerson,
    this.visitStartTime,
  });

  String? hourlyPricingId;
  String? resourceGroupId;
  String? serviceId;
  String? contractDuration;
  String? hoursCount;
  String? empcount;
  String? contactPerson;
  String? weeklyvisits;
  String? promotionCode;

  String? visitShift;
  String? days;
  String? startDate;
  String? extraVisits;
  String? newShiftStartDate;
  String? newShiftEndDate;
  String? visitStartTime;
  bool? isQuestionerDone;

  Map<String, dynamic> toJson() => {
        "hourlyPricingId": hourlyPricingId,
        "resourceGroupId": resourceGroupId,
        "serviceId": serviceId,
        "contractDuration": contractDuration,
        "hoursCount": hoursCount,
        "empcount": empcount,
        "weeklyvisits": weeklyvisits,
        "visitShift": visitShift,
        "promotionCode": promotionCode,
        "days": days,
        "startDate": startDate,
        "extraVisits": extraVisits,
        "isQuestionerDone": isQuestionerDone,
        "newShiftEndDate": newShiftEndDate,
        "newShiftStartDate": newShiftStartDate,
        "ContactPerson": contactPerson,
        "visitStartTime": visitStartTime
      };
}
