class DayCustom {
  int? index;
  String? nameEN;
  String? nameAR;
  DateTime? date;
  bool state;

  DayCustom({
    this.index,
    this.date,
    this.nameEN,
    this.nameAR,
    this.state = false ,
  });

}
class HourlyDayCustom {
  /*
{
  "dayName": "Tuesday",
  "date": "23/05/2023"
}
*/

  String? dayName;
  String? date;

  HourlyDayCustom({
    this.dayName,
    this.date,
  });
  HourlyDayCustom.fromJson(Map<String, dynamic> json) {
    dayName = json['dayName']?.toString();
    date = json['date']?.toString();
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['dayName'] = dayName;
    data['date'] = date;
    return data;
  }
}