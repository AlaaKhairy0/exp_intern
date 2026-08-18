import 'dart:convert';

import 'package:exp_intern_app/core/constants/hive_box_constants.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class LocalStorage {
  static final Box userHiveBox = Hive.box(HiveBoxConstants.userHiveBox);

  static const String tokenKey = 'authToken';
  static const String crmUserIdKey = 'crmUserId';
  static const String rawTokenKey = 'rawTokenString';

  static void saveToken(String rawTokenString) {
    try {
      if (rawTokenString.isNotEmpty) {
        final Map<String, dynamic> tokenMap = jsonDecode(rawTokenString);

        final String accessToken = tokenMap['access_token'] ?? '';

        userHiveBox.put(tokenKey, accessToken);
      }
    } catch (e) {
      userHiveBox.put(tokenKey, rawTokenString);
    }
  }

  static String getToken() {
    return userHiveBox.get(tokenKey, defaultValue: '');
  }
  static bool isTokenValid() {
    final token = getToken();
    if (token.isEmpty) return false;

    final rawToken = userHiveBox.get(rawTokenKey, defaultValue: '');

    if (rawToken.isEmpty || !rawToken.startsWith('{')) {
      return token.isNotEmpty;
    }

    try {
      final Map<String, dynamic> tokenMap = jsonDecode(rawToken);
      final String? expiresDateStr = tokenMap['.expires'];

      if (expiresDateStr == null || expiresDateStr.isEmpty) {
        return token.isNotEmpty;
      }

      final DateFormat formatter = DateFormat("EEE, dd MMM yyyy HH:mm:ss 'GMT'", 'en');
      final DateTime expiryDateTime = formatter.parse(expiresDateStr).toUtc();

      final bool isExpired = DateTime.now().toUtc().isAfter(expiryDateTime);

      return !isExpired;
    } catch (e) {
      return token.isNotEmpty;
    }
  }
  static void deleteToken() {
    userHiveBox.delete(tokenKey);
  }

  static void saveCrmUserId(String crmUserId) {
    userHiveBox.put(crmUserIdKey, crmUserId);
  }

  static String getCrmUserId() {
    return userHiveBox.get(crmUserIdKey, defaultValue: '');
  }

  static void clearAllData() {
    userHiveBox.clear();
  }
}
