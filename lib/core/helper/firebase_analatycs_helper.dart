import 'dart:io';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:gtm/gtm.dart';

import '../in_app_payment/in_app_payment_const.dart';
import '../services/apps_flyer_data.dart';

final gtm = Gtm.instance;

class FireBaseHandling {
  static logScreenView({required String screenName}) async {
    await FirebaseAnalytics.instance.logScreenView(
      screenName: screenName,
      screenClass: screenName,
      parameters: {
        'firebase_screen': screenName,
        'firebase_screen_class': screenName,
      },
    );
    // Push event
    gtm.push('screen_view', parameters: {'gtm_screen': screenName});
  }

  static logEvent({required String eventName, required Map eventValues}) async {
    Map<String, Object> eventValuesWithPlatform = {
      ...eventValues,
      "platform": Platform.isIOS ? "IOS" : "Android",
    };
    await FirebaseAnalytics.instance.logEvent(
      name: eventName,
      parameters: eventValuesWithPlatform,
    );
  }

  static logPurchaseEvent({
    required double purchaseValue,
    required String currency,
    String? itemName,
    String? itemId,
    String? itemCategory,
  }) async {
    Map<String, Object> eventValuesWithPlatform = {
      "platform": Platform.isIOS ? "IOS" : "Android",
    };
    await FirebaseAnalytics.instance.logPurchase(
      value: purchaseValue,
      currency: currency,
      items: [
        AnalyticsEventItem(
          itemName: itemName,
          itemId: itemId,
          itemCategory: itemCategory,
          price: purchaseValue,
          quantity: 1,
        ),
      ],
      parameters: eventValuesWithPlatform,
    );
  }

  static logAddToCartEvent({
    required String productId,
    required String productName,
    required String category,
    required double price,
  }) {
    FirebaseAnalytics.instance.logAddToCart(
      currency: 'SAR',
      value: price,
      items: [
        AnalyticsEventItem(
          itemId: productId,
          itemCategory: category,
          itemName: productName,
          price: price,
          quantity: 1,
        ),
      ],
    );
  }

  static logCheckoutEvent({
    required String checkoutId,
    String? checkoutName,
    String? checkoutCategory,
    required double checkoutPrice,
  }) {
    FirebaseAnalytics.instance.logBeginCheckout(
      currency: InAppPaymentSetting.CurrencyCode,
      value: checkoutPrice,
      items: [
        AnalyticsEventItem(
          itemId: checkoutId,
          itemCategory: checkoutCategory,
          itemName: checkoutName,
          price: checkoutPrice,
          quantity: 1,
        ),
      ],
    );
  }

  /// Convert parameter names to AppsFlyer format (adds 'af_' prefix)
  /// [params] The original parameters
  /// Returns a new map with 'af_' prefix added to keys
  static Map<String, dynamic> convertToAppsFlyerParams(
    Map<String, dynamic> params,
  ) {
    return Map<String, dynamic>.from(
      params.map((key, value) => MapEntry('af_$key', value)),
    );
  }

  /// Convert parameter names to Firebase format (removes 'af_' prefix if present)
  /// [params] The original parameters
  /// Returns a new map with 'af_' prefix removed from keys
  static Map<String, dynamic> convertToFirebaseParams(
    Map<String, dynamic> params,
  ) {
    return Map<String, dynamic>.from(
      params.map((key, value) {
        // Remove 'af_' prefix if present, otherwise keep the key as is
        final newKey = key.startsWith('af_') ? key.substring(3) : key;
        return MapEntry(newKey, value);
      }),
    );
  }

  /// Log event to multiple analytics platforms with different event names
  /// Automatically converts parameter names according to each platform's requirements
  /// [eventPayload] The base event parameters (without platform-specific prefixes)
  /// [appsFlyerEventName] The event name for AppsFlyer
  /// [firebaseEventName] The event name for Firebase Analytics
  static logEventToMultiplePlatforms({
    required Map<String, dynamic> eventPayload,
    required String appsFlyerEventName,
    required String firebaseEventName,
  }) {
    final appsFlyerPayload = convertToAppsFlyerParams(eventPayload);
    final firebasePayload = convertToFirebaseParams(eventPayload);

    AppsFlyerData().appFlyerLogEvent(appsFlyerEventName, appsFlyerPayload);
    logEvent(eventName: firebaseEventName, eventValues: firebasePayload);
  }
}
