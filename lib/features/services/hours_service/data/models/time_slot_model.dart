class TimeSlotModel {
  final String? key;
  final String? value;
  final String? minDate;
  final String? maxDate;
  final List<String>? enableDays;
  final List<String>? disableDates;

  const TimeSlotModel({
    this.key,
    this.value,
    this.minDate,
    this.maxDate,
    this.enableDays,
    this.disableDates,
  });

  factory TimeSlotModel.fromJson(Map<String, dynamic> json) {
    return TimeSlotModel(
      key: json['key'] as String?,
      value: json['value'] as String?,
      minDate: json['minDate'] as String?,
      maxDate: json['maxDate'] as String?,
      enableDays: (json['enableDays'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      disableDates: (json['disableDates'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }

}