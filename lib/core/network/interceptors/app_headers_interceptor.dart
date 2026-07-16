import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../config/app_config.dart';
import 'dart:io';

import '../../local_storage/local_storage.dart';
import '../../utils/routes_manager.dart';

class AppHeadersInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final String currentLang = AppConfig.langCode;
    final bool requiresAuth = options.extra['requiresAuth'] ?? true;

    if (requiresAuth) {
      // 🌟 فحص هل التوكن صالح وغير منتهي الصلاحية
      if (LocalStorage.isTokenValid()) {
        final String token = LocalStorage.getToken();
        options.headers['Authorization'] = 'bearer $token';
      } else {
        LocalStorage.clearAllData();

        Get.offAllNamed(RoutesManager.login);

        Get.snackbar(
          'انتهت الجلسة', // العنوان
          'انتهت صلاحية تسجيل الدخول، يرجى تسجيل الدخول مرة أخرى.', // الرسالة
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 4),
        );

        return handler.reject(
          DioException(
            requestOptions: options,
            error: 'Token expired',
            type: DioExceptionType.cancel,
          ),
        );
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
