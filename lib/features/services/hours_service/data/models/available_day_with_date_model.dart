class AvailableDayWithDateModel {
  final String? dayName;
  final String? date;

  AvailableDayWithDateModel({
    this.dayName,
    this.date,
  });

  factory AvailableDayWithDateModel.fromJson(Map<String, dynamic> json) {
    return AvailableDayWithDateModel(
      dayName: json['dayName'] as String?,
      date: json['date'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dayName': dayName,
      'date': date,
    };
  }
}