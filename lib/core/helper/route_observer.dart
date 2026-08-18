import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:gtm/gtm.dart';

import '../services/apps_flyer_data.dart';
import 'firebase_analatycs_helper.dart';

final gtm = Gtm.instance;

class MyRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  @override
  void didPush(Route route, Route? previousRoute) async {
    final routeName = route.settings.name?.toString().toLowerCase().replaceAll(
      "/",
      "",
    );

    if (routeName != null && routeName.isNotEmpty) {
      final screenName = Platform.isIOS ? "ios_$routeName" : routeName;

      await FireBaseHandling.logScreenView(screenName: screenName);

      AppsFlyerData().appFlyerLogEvent("screen_view", {
        'appsflyer_screen': screenName,
      });
    }

    super.didPush(route, previousRoute);
  }
}
