import 'package:dio/dio.dart';
import '../../config/app_config.dart';
import 'dart:io';

import '../../local_storage/local_storage.dart';

class AppHeadersInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final String currentLang = AppConfig.langCode;
    final bool requiresAuth = options.extra['requiresAuth'] ?? true;

    if (requiresAuth) {
      final String token = LocalStorage.getToken();
      if (token.isNotEmpty) {
        options.headers['Authorization'] = 'bearer $token';
      }
    }

    String platform = 'Unknown';
    if (Platform.isAndroid) {
      platform = 'android';
    } else if (Platform.isIOS) {
      platform = 'ios';
    }

    options.path = '$currentLang/api/${options.path}';

    options.headers.addAll({
      'Content-Type': 'application/json',
      'version': AppConfig.appVersion,
      'platform': platform,
      'source': AppConfig.appSource,
    });
    super.onRequest(options, handler);
  }
}
