import 'dart:developer';
import 'package:exp_intern_app/core/helper/local_store.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

import '../utility/app_setting.dart';
import '../utility/local_storge_key.dart';

class OneSignalManager {
  static Future<void> init() async {
    if (AppSetting.oneSignalKey != null) {
      OneSignal.initialize(AppSetting.oneSignalKey);
    }

    // طلب الإذن من المستخدم
    OneSignal.Notifications.requestPermission(true).then((permissionGranted) {
      log("Notification permission granted: $permissionGranted");
    });

    // التحقق من حالة الاشتراك
    final isSubscribed = OneSignal.User.pushSubscription.optedIn ?? false;
    log("Is subscribed to OneSignal: $isSubscribed");

    if (isSubscribed) {
      playerId = OneSignal.User.pushSubscription.id;
      log("Player ID: ${playerId}");
      if (playerId != null) {
        await AppLocalStore.setString(
          LocalStoreNames.playerId,
          playerId!,
        );
      }
    } else {
      log("User is not subscribed to OneSignal");
      await OneSignal.User.pushSubscription.optIn();
      playerId = OneSignal.User.pushSubscription.id;
      log("New Player ID: ${playerId}");
      if (playerId != null) {
        await AppLocalStore.setString(
          LocalStoreNames.playerId,
          playerId!,
        );
      }
    }

    // إعداد المستمعات
    OneSignal.Notifications.addForegroundWillDisplayListener((event) {
      event.preventDefault();
      event.notification.display();
    });

    OneSignal.Notifications.addClickListener((event) {
      log("Notification clicked: ${event.notification}");
    });
  }

  static Future<String?> getDeviceId() async {
    OneSignal.initialize(AppSetting.oneSignalKey);
    OneSignal.User.pushSubscription.optIn();
    final userId = OneSignal.User.pushSubscription.id;
    return userId;
  }

  static bool hasPermission() {
    return OneSignal.Notifications.permission;
  }
}
