class DynamicHourlyReservationModel {
  final String? selectedHourlyPricingId;
  final String? resourceGroupId;
  final String? serviceId;
  final String? days;
  final String? contractStartDate;
  final int? contractDuration;
  final int? noOfVisits;
  final String? districtId;
  final int? hoursCount;
  final int? empCount;
  final int? weeklyVisits;
  final String? cityId;
  final String? promotionCode;
  final int? visitShift;
  final String? crmUserId;
  final String? startDate;
  final String? newShiftStartDate;
  final String? newShiftEndDate;
  final String? timeSlotId;

  DynamicHourlyReservationModel({
    this.selectedHourlyPricingId,
    this.resourceGroupId,
    this.serviceId,
    this.days,
    this.contractStartDate,
    this.contractDuration,
    this.noOfVisits,
    this.districtId,
    this.hoursCount,
    this.empCount,
    this.weeklyVisits,
    this.cityId,
    this.promotionCode,
    this.visitShift,
    this.crmUserId,
    this.startDate,
    this.newShiftStartDate,
    this.newShiftEndDate,
    this.timeSlotId,
  });

  Map<String, dynamic> toJson() {
    return {
      if (selectedHourlyPricingId != null) 'selectedHourlyPricingId': selectedHourlyPricingId,
      if (resourceGroupId != null) 'resourceGroupId': resourceGroupId,
      if (serviceId != null) 'serviceId': serviceId,
      if (days != null) 'days': days,
      if (contractStartDate != null) 'contractStartDate': contractStartDate,
      if (contractDuration != null) 'contractDuration': contractDuration,
      if (noOfVisits != null) 'noOfVisits': noOfVisits,
      if (districtId != null) 'districtId': districtId,
      if (hoursCount != null) 'hoursCount': hoursCount,
      if (empCount != null) 'empcount': empCount,
      if (weeklyVisits != null) 'weeklyvisits': weeklyVisits,
      if (cityId != null) 'cityId': cityId,
      if (promotionCode != null) 'promotionCode': promotionCode,
      if (visitShift != null) 'visitShift': visitShift,
      if (crmUserId != null) 'crmUserId': crmUserId,
      if (startDate != null) 'startDate': startDate,
      if (newShiftStartDate != null) 'newShiftStartDate': newShiftStartDate,
      if (newShiftEndDate != null) 'newShiftEndDate': newShiftEndDate,
      if (timeSlotId != null) 'timeSlotId': timeSlotId,
    };
  }

  Map<String, dynamic> toSelectPackageJson() {
    return {
      'hourlyPricingId': selectedHourlyPricingId,
      'resourceGroupId': resourceGroupId,
      'serviceId': serviceId,
      'contractDuration': contractDuration?.toString() ?? '1',
      'hoursCount': hoursCount?.toString() ?? '4',
      'timeSlotId': timeSlotId,
      'empcount': empCount ?? 1,
      'weeklyvisits': weeklyVisits ?? 1,
      'visitShift': visitShift ?? 1,
      'promotionCode': promotionCode,
      'days': days,
      'startDate': contractStartDate ?? startDate,
      // 'extraVisits': '0',
      // 'isQuestionerDone': true,
      // 'newShiftEndDate': newShiftEndDate,
      // 'newShiftStartDate': newShiftStartDate,
      // 'ContactPerson': null,
    };
  }

  DynamicHourlyReservationModel copyWith({
    String? selectedHourlyPricingId,
    String? resourceGroupId,
    String? serviceId,
    String? days,
    String? contractStartDate,
    int? contractDuration,
    int? noOfVisits,
    String? districtId,
    int? hoursCount,
    int? empCount,
    int? weeklyVisits,
    String? cityId,
    String? promotionCode,
    int? visitShift,
    String? crmUserId,
    String? startDate,
    String? newShiftStartDate,
    String? newShiftEndDate,
    String? timeSlotId,
  }) {
    return DynamicHourlyReservationModel(
      selectedHourlyPricingId: selectedHourlyPricingId ?? this.selectedHourlyPricingId,
      resourceGroupId: resourceGroupId ?? this.resourceGroupId,
      serviceId: serviceId ?? this.serviceId,
      days: days ?? this.days,
      contractStartDate: contractStartDate ?? this.contractStartDate,
      contractDuration: contractDuration ?? this.contractDuration,
      noOfVisits: noOfVisits ?? this.noOfVisits,
      districtId: districtId ?? this.districtId,
      hoursCount: hoursCount ?? this.hoursCount,
      empCount: empCount ?? this.empCount,
      weeklyVisits: weeklyVisits ?? this.weeklyVisits,
      cityId: cityId ?? this.cityId,
      promotionCode: promotionCode ?? this.promotionCode,
      visitShift: visitShift ?? this.visitShift,
      crmUserId: crmUserId ?? this.crmUserId,
      startDate: startDate ?? this.startDate,
      newShiftStartDate: newShiftStartDate ?? this.newShiftStartDate,
      newShiftEndDate: newShiftEndDate ?? this.newShiftEndDate,
      timeSlotId: timeSlotId ?? this.timeSlotId,
    );
  }
}