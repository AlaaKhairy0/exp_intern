import 'package:intl/intl.dart';

DateTime covertStringToDateTime({required String dataTime}) {
  return DateFormat("MM/dd/yyyy").parse(dataTime);
}


DateTime covertStringToDateTimeDayMonth({required String dataTime}) {
  return DateFormat("dd/MM/yyyy").parse(dataTime);
}