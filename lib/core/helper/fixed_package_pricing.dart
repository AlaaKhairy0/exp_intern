import 'package:get/get_utils/get_utils.dart';
import '../utility/all_app_words.dart';

class FixedPackagePricing{

  /// HOURLY Check Value
  static checkValue({required List<String> type, String? value}) {
    try{
      if (type.isNotEmpty) {
        if (type[0].toString() == "string") {
          return value;
        } else if (type[0] == "percent" || type[0] == "currency") {
          var val = double.parse(value!);
          return val.toStringAsFixed(int.parse(type[1]));
        }
      } else {
        return value;
      }
    }catch (_){}

  }
  /// HOURLY
  static checkPricingType( {required List<String>? type}) {
      if (type?.isNotEmpty==true) {
        if (type![0].toLowerCase() == "string") {
          return "";
        } else if (type[0].toLowerCase() == "percent") {
          return "%";
        } else if (type[0].toLowerCase() == "currency") {
          return IndivL.riyal.tr;
        } else {
          return "";
        }
      } else {
        return "";
      }


  }
  /// INDIV
  static checkPricingIndivType( {required String type}) {

    try{
      if (type.toLowerCase() == "string") {
        return "";
      } else if (type.toLowerCase() == "percent") {
        return "%";
      } else if (type.toLowerCase() == "currency") {
        return IndivL.riyal.tr;
      } else {
        return "";
      }
    }catch (_){}
  }

}