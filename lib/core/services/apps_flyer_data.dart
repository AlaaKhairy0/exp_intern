import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:appsflyer_sdk/appsflyer_sdk.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../components/alert/custom_alert_message.dart';
import '../in_app_payment/in_app_payment_const.dart';
import '../routes/routes.dart';
import '../utility/all_app_words.dart';
import '../utility/app_setting.dart';
import 'apps_flyer_user_params.dart';
import '../models/deep_link.dart';

AppsFlyerOptions appsFlyerOptions = AppsFlyerOptions(
  afDevKey: 'sVvVBeCQHY8j77dkdTmUrF',
  appId: '1491310421',
  showDebug: true,
  timeToWaitForATTUserAuthorization: 50,
  // for iOS 14.5
  disableAdvertisingIdentifier: false,
  // Optional field
  disableCollectASA: false,
); // Optional field
AppsflyerSdk appsflyerSdk = AppsflyerSdk(appsFlyerOptions);

class AppsFlyerData {
  late Map deepLinkData;
  late Map gcd;
  String? mediaSource;

  // called on every foreground
  Future<void> appsFlyerInit() async {
    // Optional field

    await appsflyerSdk.initSdk(
      registerConversionDataCallback: true,
      registerOnAppOpenAttributionCallback: true,
      registerOnDeepLinkingCallback: true,
    );

    appsflyerSdk.onInstallConversionData((res) {
      mediaSource = res['media_source'] ?? 'organic';
      print("onInstallConversionData res: " + res.toString());
    });

    appsflyerSdk.onAppOpenAttribution((res) {
      print("onAppOpenAttribution res: " + res.toString());
      deepLinkData = res;
      mediaSource = deepLinkData['media_source'] ?? 'organic';
    });

    appsflyerSdk.onDeepLinking((DeepLinkResult dp) {
      switch (dp.status) {
        case Status.FOUND:
          isDeepLinkFound = true;
          String result = jsonEncode(dp);
          print("onDeepLinking result: " + result);
          deepLinkModel = DeepLinkModel.fromJson(jsonDecode(result));
          // Handle deep link even when app is in foreground
          // Use WidgetsBinding to ensure navigation happens after widget tree is ready
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Future.delayed(const Duration(milliseconds: 100), () {
              // _handleDeepLinkInForeground();
            });
          });
        default:
          break;
      }
    });
  }

  // uniLinkHandler(String startScreen) async {
  //   if (deepLinkModel.deepLink!.path!.toLowerCase() ==
  //       DeepLinkingValue.visitAppPath) {
  //     goToWithRemoveRoute(
  //       screenNames: ScreenNames.main,
  //       backToHome: false,
  //     );
  //   } else if (deepLinkModel.deepLink!.path!.toLowerCase().contains(
  //     DeepLinkingValue.visitsPath,
  //   )) {
  //     if (BlocProvider.of<UserCubit>(
  //       Get.context!,
  //       listen: false,
  //     ).iSUserVisitor) {
  //       await customAlertMessage(
  //         txt: AppWords.toContinueYouShouldLoginFirst.tr,
  //         alertType: AlertType.darlingCustomer,
  //         onClick: () {
  //           goToWithRemoveRoute(screenNames: startScreen, backToHome: false);
  //         },
  //       );
  //     } else {
  //       // goToWithRemoveRoute(
  //       //   screenNames: ScreenNames.userAllVisitsScreen,
  //       //   backToHome: false,
  //       // );
  //     }
  //   } else if (deepLinkModel.deepLink!.path!.toLowerCase().contains(
  //     DeepLinkingValue.notificationPath,
  //   )) {
  //     if (BlocProvider.of<UserCubit>(
  //       Get.context!,
  //       listen: false,
  //     ).iSUserVisitor) {
  //       await customAlertMessage(
  //         txt: AppWords.toContinueYouShouldLoginFirst.tr,
  //         alertType: AlertType.darlingCustomer.tr,
  //         onClick: () {
  //           goToWithRemoveRoute(screenNames: startScreen, backToHome: false);
  //         },
  //       );
  //     } else {
  //       // goToWithRemoveRoute(
  //       //   screenNames: ScreenNames.userNotificationScreen,
  //       //   backToHome: false,
  //       // );
  //     }
  //   } else if (deepLinkModel.deepLink!.path!.toLowerCase().contains(
  //     DeepLinkingValue.offerPath,
  //   )) {
  //     // goToScreen(screenNames: ScreenNames.offersScreen);
  //   } else {
  //     goToWithRemoveRoute(screenNames: startScreen, backToHome: false);
  //   }
  // }

  static bool _isHandlingDeepLink = false;

  // void _handleDeepLinkInForeground() {
  //   if (deepLinkModel.deepLink != null && Get.context != null) {
  //     // Prevent multiple simultaneous navigation attempts
  //     if (_isHandlingDeepLink) {
  //       print("Deep link navigation already in progress, skipping...");
  //       return;
  //     }
  //
  //     _isHandlingDeepLink = true;
  //
  //     try {
  //       // Check if we're not on splash screen to avoid navigation conflicts
  //       String currentRoute = Get.currentRoute;
  //       if (currentRoute != '/${ScreenNames.splashScreen}' &&
  //           currentRoute != ScreenNames.splashScreen) {
  //         // Use multiple delays to ensure widget tree is fully ready
  //         Future.delayed(const Duration(milliseconds: 200), () {
  //           WidgetsBinding.instance.addPostFrameCallback((_) {
  //             Future.delayed(const Duration(milliseconds: 100), () {
  //               if (Get.context != null && deepLinkModel.deepLink != null) {
  //                 try {
  //                   // Use GetX navigation which handles GlobalKey better
  //                   SplashData splashData = SplashData();
  //                   splashData.checkToRedirectScreen();
  //                 } catch (e) {
  //                   print("Error handling deep link navigation: $e");
  //                 } finally {
  //                   _isHandlingDeepLink = false;
  //                 }
  //               } else {
  //                 _isHandlingDeepLink = false;
  //               }
  //             });
  //           });
  //         });
  //       } else {
  //         // Still on splash, wait for it to finish
  //         Future.delayed(const Duration(milliseconds: 2500), () {
  //           if (Get.context != null && deepLinkModel.deepLink != null) {
  //             try {
  //               String currentRoute = Get.currentRoute;
  //               if (currentRoute != '/${ScreenNames.splashScreen}' &&
  //                   currentRoute != ScreenNames.splashScreen) {
  //                 WidgetsBinding.instance.addPostFrameCallback((_) {
  //                   Future.delayed(const Duration(milliseconds: 100), () {
  //                     if (Get.context != null &&
  //                         deepLinkModel.deepLink != null) {
  //                       try {
  //                         // SplashData splashData = SplashData();
  //                         // splashData.checkToRedirectScreen();
  //                       } catch (e) {
  //                         print("Error retrying deep link navigation: $e");
  //                       } finally {
  //                         _isHandlingDeepLink = false;
  //                       }
  //                     } else {
  //                       _isHandlingDeepLink = false;
  //                     }
  //                   });
  //                 });
  //               } else {
  //                 _isHandlingDeepLink = false;
  //               }
  //             } catch (e) {
  //               print("Error retrying deep link navigation: $e");
  //               _isHandlingDeepLink = false;
  //             }
  //           } else {
  //             _isHandlingDeepLink = false;
  //           }
  //         });
  //       }
  //     } catch (e) {
  //       print("Error in _handleDeepLinkInForeground: $e");
  //       _isHandlingDeepLink = false;
  //       // Fallback: try again after delay
  //       Future.delayed(const Duration(milliseconds: 1500), () {
  //         if (Get.context != null &&
  //             deepLinkModel.deepLink != null &&
  //             !_isHandlingDeepLink) {
  //           try {
  //             WidgetsBinding.instance.addPostFrameCallback((_) {
  //               Future.delayed(const Duration(milliseconds: 100), () {
  //                 if (Get.context != null && deepLinkModel.deepLink != null) {
  //                   try {
  //                     // SplashData splashData = SplashData();
  //                     // splashData.checkToRedirectScreen();
  //                   } catch (e2) {
  //                     print("Error in fallback deep link navigation: $e2");
  //                   } finally {
  //                     _isHandlingDeepLink = false;
  //                   }
  //                 } else {
  //                   _isHandlingDeepLink = false;
  //                 }
  //               });
  //             });
  //           } catch (e2) {
  //             print("Error in fallback deep link navigation: $e2");
  //             _isHandlingDeepLink = false;
  //           }
  //         } else {
  //           _isHandlingDeepLink = false;
  //         }
  //       });
  //     }
  //   } else {
  //     _isHandlingDeepLink = false;
  //   }
  // }

  Future<bool?> appFlyerLogEvent(
    String eventName,
    Map eventValues, {
    String? price,
  }) async {
    // Copy to a typed map: payloads from Map.map() can be Map<dynamic, dynamic>
    // at runtime, which breaks addAll against Map<String, dynamic> on some SDKs.
    final map = Map<String, dynamic>.from(eventValues);
    String sorceForMedia = mediaSource ?? "organic";

    var eventNameWithPlatform =
        Platform.isIOS ? "ENAYA_IOS_$eventName" : "ENAYA_ANDROID_$eventName";
    var platformTypeName = Platform.isIOS ? "IOS" : "Android";
    map['platform'] = platformTypeName;
    if (eventName == EventNames.flyerPurchaseSuccess) {
      map['mediaSource'] = sorceForMedia;
    }
    if (_appsFlyerEventsWithUserIdentity.contains(eventName)) {
      // _attachAppsFlyerUserIdentity(map);
    }
    log(
      map.toString() + " eventNameWithPlatform: $eventName",
      name: "AppsFlyerData logEvent",
    );
    return await appsflyerSdk.logEvent(eventNameWithPlatform, map);
  }

  Future<bool?> appFlyerLogPurchase(String price) async {
    try {
      var platformTypeName = Platform.isIOS ? "IOS" : "Android";
      String sorceForMedia = mediaSource ?? "organic";
      final purchaseValues = <String, dynamic>{
        'af_revenue': price,
        'af_currency': InAppPaymentSetting.CurrencyCode,
        'mediaSource': sorceForMedia,
        'platform': platformTypeName,
      };
      // _attachAppsFlyerUserIdentity(purchaseValues);
      await appsflyerSdk.logEvent(
        EventNames.flyerPurchaseSuccess,
        purchaseValues,
      );
      print("appFlyerLogPurchase success with price: $price");
      return true;
    } on Exception catch (e) {
      print("Error in appFlyerLogPurchase: $e");
      // TODO
      return false;
    }
  }

  Future<bool?> appFlyerLogCheckout(
    String checkoutId, {
    String? checkoutName,
    String? checkoutCategory,
    double? checkoutPrice,
  }) async {
    try {
      var platformTypeName = Platform.isIOS ? "IOS" : "Android";
      String sorceForMedia = mediaSource ?? "organic";
      final checkoutValues = <String, dynamic>{
        'af_content_id': checkoutId,
        if (checkoutName != null) 'af_content': checkoutName,
        if (checkoutCategory != null) 'af_content_type': checkoutCategory,
        if (checkoutPrice != null) 'af_price': checkoutPrice.toString(),
        'af_currency': InAppPaymentSetting.CurrencyCode,
        'mediaSource': sorceForMedia,
        'platform': platformTypeName,
      };
      // _attachAppsFlyerUserIdentity(checkoutValues);
      await appsflyerSdk.logEvent(EventNames.flyerCheckout, checkoutValues);
      print(
        "appFlyerLogCheckout success with checkoutId: $checkoutId, checkoutName: $checkoutName, checkoutCategory: $checkoutCategory, checkoutPrice: $checkoutPrice",
      );
      return true;
    } on Exception catch (e) {
      print("Error in appFlyerLogCheckout: $e");
      return false;
    }
  }
}

class EventNames {
  static const flyerLogin = 'af_customer_login';
  static const login = 'customer_login';
  static const visitor = 'Visitor';
  static const flyerRegistration = 'af_customer_register';
  static const registration = 'customer_register';
  static const pageView = 'pageView';
  static const createHourlyContract = 'create_hourly_success';
  static const createIndividualContract =
      'create_IndividualContractRequest_success';
  static const createIndividualContractRequestManqool =
      'create_IndividualContractRequestManqool_success';
  static const purchaseOpen = 'Purchase_open';
  static const flyerPurchaseSuccess = 'af_purchase';
  static const purchaseSuccess = 'purchase_success';
  static const purchaseFailure = 'Purchase_failure';
  static const flyerAddToCart = 'af_add_to_cart';
  static const addToCart = 'add_to_cart';
  static const flyerCheckout = 'af_initiated_checkout';
}

/// AppsFlyer event names that should include user identity custom parameters.
const Set<String> _appsFlyerEventsWithUserIdentity = {
  EventNames.flyerAddToCart,
  EventNames.flyerCheckout,
  EventNames.flyerPurchaseSuccess,
  EventNames.flyerLogin,
  EventNames.flyerRegistration,
};

// void _attachAppsFlyerUserIdentity(Map<String, dynamic> eventValues) {
//   final ctx = Get.context;
//   if (ctx == null) return;
//   try {
//     final user = BlocProvider.of<UserCubit>(ctx, listen: false).state.userData;
//     mergeAfUserParamsIfAbsent(eventValues, user);
//     log(eventValues.toString() + " eventValues: $eventValues");
//   } catch (e) {
//     log(
//       "Error in _attachAppsFlyerUserIdentity: ${e.toString()}",
//       name: "AppsFlyerData",
//     );
//   }
// }

class DeepLinkingValue {
  // static const String notification = "pn_notifications";
  // static const String visits = "pn_visitdetails";
  // static const String individualOffer = "pn_indvoffer";
  // static const String hourlyOffer = "pn_houroffer";
  // static const String visitapp = "openapp";

  static const String notificationPath = "notification";
  static const String visitsPath = "visit";
  // static const String individualOfferPath = "/IndvOffers";
  // static const String hourlyOfferPath = "/HourlyOffers";
  static const String offerPath = "offer";
  static const String visitAppPath = "visitapp";
}
