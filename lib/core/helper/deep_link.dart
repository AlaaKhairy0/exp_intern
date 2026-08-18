// import 'dart:convert';

// import 'package:appsflyer_sdk/appsflyer_sdk.dart';
// import 'package:enaya/routes/routes.dart';
// import 'package:get/get.dart';

// import '../in_app_payment/in_app_payment_const.dart';
// import '../models/deep_link.dart';

// AppsflyerSdk appsflyerSdk = AppsflyerSdk(DeepLink.appsFlyerOptions());

// class DeepLink {
//   static bool isDeepLinkFound = false;
//   static DeepLinkModel? deepLinkModel;

//   static appsFlyerOptions() {
//     AppsFlyerOptions appsFlyerOptions = AppsFlyerOptions(
//         afDevKey: 'sVvVBeCQHY8j77dkdTmUrF',
//         appId: '1491310421',
//         showDebug: true,
//         timeToWaitForATTUserAuthorization: 50,
//         disableAdvertisingIdentifier: false,
//         disableCollectASA: false);

//     return appsFlyerOptions;
//   }

//   static appsFlyerInit() async {
//     appsflyerSdk.initSdk(
//         registerConversionDataCallback: true,
//         registerOnAppOpenAttributionCallback: true,
//         registerOnDeepLinkingCallback: true);

//     appsflyerSdk.onDeepLinking(
//       (DeepLinkResult dp) {
//         switch (dp.status) {
//           case Status.FOUND:
//             isDeepLinkFound = true;
//             String result = jsonEncode(dp);
//             deepLinkModel = DeepLinkModel.fromJson(jsonDecode(result));
//             if(Get.currentRoute != ScreenNames.splashScreen &&
//                     deepLinkModel?.deepLink?.scheme != InAppPaymentSetting.ShopperResultUrl){
//               goToWithRemoveRoute(screenNames: ScreenNames.splashScreen);
//             }
//             break;
//           default:
//             break;
//         }
//       },
//     );
//   }

//   static DeepLinkModel? getDeepLinkResult() {
//     if (DeepLink.isDeepLinkFound) {
//       return DeepLink.deepLinkModel;
//     }
//     return null;
//   }
// }
