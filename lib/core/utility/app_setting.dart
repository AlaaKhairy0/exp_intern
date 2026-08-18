// import 'package:enaya/models/deep_link.dart';

import '../models/deep_link.dart';

class AppSetting {
  /// DEVELOPMENT
  // static const String serviceURL = '';

  /// TEST
  //  static const String serviceURL = 'https://crmdemo.excp.sa:8004/Api/';
  // static const String serviceURL = 'https://testenaya.excp.sa:8009/';
  // static const String serviceURLForUmbracoFile = 'https://testenaya.excp.sa:8012/';

  ///TEST ON LIVE
// static const String serviceURL = 'http://enaya.sa:8006/';

  ///LIVE
  static const String serviceURL = 'https://mueen-apitest.azurewebsites.net/';
  static const String serviceURLForUmbracoFile = 'https://enaya.sa:8012/';

  static const String privacyPolicy = 'https://enaya.sa/Home/About';
  static const bool isTestMode = false;
  static const bool showRequestInspector = true;
  static const int pageSize = 10;
  static const String oneSignalKey =
      "b1ace200-2e03-4f2e-ac42-3cffb28a3227"; // enaya App Id
  static const String getLocationUrl =
      'http://www.geoplugin.net/json.gp?jsoncallback=?';
  static const String googleMapKeyAndroid =
      "AIzaSyDVlS9lyJY9gf2Iev6Nfi12OA8AC5OGAR8"; // enaya ANDROID KEY
  static const String googleMapKeyIOS =
      "AIzaSyDwzLOTDs0NGJt1b_SH03WoDVq6hh2QA_w"; // enaya IOS KEY
}

String globalLang = '';
bool isArabic = true;
bool isOutSA = false;
String? playerId;
bool isDeepLinkFound = false;
Function() deepLinkOfferAfterLogin = () {};
DeepLinkModel deepLinkModel = DeepLinkModel();
