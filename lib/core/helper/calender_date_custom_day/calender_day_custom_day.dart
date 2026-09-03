import '../../../features/services/hours_service/data/models/available_day_with_date_model.dart';
import '../../utility/app_setting.dart';
import 'model/day_custom.dart';
import 'package:intl/intl.dart';

class DaysManger {
  //! Load Day [ day index of weekday , Name English ,Name عربي]
  static List<DayCustom> loadDayList() {
    List<DayCustom> dayList = [];
    dayList.add(DayCustom(index: 1, nameAR: "الإثنين", nameEN: "Monday"));
    dayList.add(DayCustom(index: 2, nameAR: "الثلاثاء", nameEN: "Tuesday"));
    dayList.add(DayCustom(index: 3, nameAR: "الأربعاء", nameEN: "Wednesday"));
    dayList.add(DayCustom(index: 4, nameAR: "الخميس", nameEN: "Thursday"));
    dayList.add(DayCustom(index: 6, nameAR: "السبت", nameEN: "Saturday"));
    dayList.add(DayCustom(index: 7, nameAR: "الأحد", nameEN: "Sunday"));
    dayList.add(DayCustom(index: 5, nameAR: "الجمعة", nameEN: "Friday"));
    return dayList;
  }

  ///This function take list of string day and return [List<DayCustom>]
  ///[list<string> daylistString]
  static List<DayCustom> getDaysCustom(List<String?> dayListString) {
    List<DayCustom> tempdayList = [];
    for (var stringDay in dayListString) {
      if (isArabic) {
        tempdayList.add(loadDayList()
            .where((element) => element.nameAR == stringDay)
            .first);
      } else {
        tempdayList.add(loadDayList()
            .where((element) => element.nameEN == stringDay)
            .first);
      }
    }
    return tempdayList;
  }
  static DateTime convertStringToDate(String val) {
    List<String> temp=val.split('/');
    String date = '${temp[2]}-${temp[1]}-${temp[0]}';
    return DateFormat("yyyy-MM-dd").parse(date);
  }
  static List<DayCustom> getDaysCustomEn(List<String> dayListString) {
    List<DayCustom> tempDayList = [];

    for (var stringDay in dayListString) {
      tempDayList.add(
          loadDayList().where((element) => element.nameEN == stringDay).first);
    }

    return tempDayList;
  }
  static List<DayCustom> getDaysCustomEnWithDate(List<AvailableDayWithDateModel> dayListString) {
    List<DayCustom> tempDayList = [];

    for (var stringDay in dayListString) {
      var day = loadDayList().where((element) => element.nameEN == stringDay.dayName).first;
      print('stringDay.date');
      print(stringDay.date);
      day.date = getDateFromString(stringDay.date!);
      print(day.date);
      tempDayList.add(
          day);
    }

    return tempDayList;
  }

  static getdayformated(String datestring) {
    return DateFormat('dd/MM/y')
        .format(DateTime.parse(datestring))
        .toLowerCase();
  }

  static getDayFormatedString(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  static DateTime getDateFromString(String date) {
    DateFormat dateFormat = DateFormat('dd/MM/y');
    return dateFormat.parse(date);
  }

  static String? getSelectedDayString(List<DayCustom> dayCustomList) {
    String? temp;
    for (var e in dayCustomList) {
      if (temp == null || dayCustomList.length == 1) {
        temp = e.nameEN;
      } else {
        temp = '$temp,${e.nameEN!}';
      }
    }
    return temp;
  }

  static String? getSelectedDayStringAR(List<DayCustom> daycustomList) {
    String? temp;
    for (var e in daycustomList) {
      if (temp == null || daycustomList.length == 1) {
        temp = e.nameAR;
      } else {
        temp = '$temp,${e.nameAR!}';
      }
    }
    return temp;
  }

  static List<String> sortDays(List<HourlyDayCustom> unsortedDays) {
    var daysSort = [
      'Saturday',
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday'
    ];
    List<String> sortedDays = [];
    for (var value in daysSort) {
      {
          if (unsortedDays.contains(value)) {sortedDays.add(value);}
        }
    }
    return sortedDays;
  }
}
