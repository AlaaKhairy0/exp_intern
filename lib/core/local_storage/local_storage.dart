import 'dart:convert';

import 'package:exp_intern_app/core/constants/hive_box_constants.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LocalStorage {
  static final Box userHiveBox = Hive.box(HiveBoxConstants.userHiveBox);

  static const String tokenKey = 'authToken';
  static const String crmUserIdKey = 'crmUserId';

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
