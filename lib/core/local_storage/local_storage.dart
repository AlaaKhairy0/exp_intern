import 'dart:convert';
import 'package:exp_intern_app/core/constants/hive_box_constants.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../../features/authentication/data/models/login_response_model.dart';

class LocalStorage {
  static final Box userHiveBox = Hive.box(HiveBoxConstants.userHiveBox);

  static const String tokenKey = 'authToken';
  static const String crmUserIdKey = 'crmUserId';
  static const String rawTokenKey = 'rawTokenString';

  static void saveToken(TokenModel tokenModel) {
    try {
      final String rawAccessTokenString = tokenModel.accessToken ?? '';

      if (rawAccessTokenString.isNotEmpty) {
        userHiveBox.put(rawTokenKey, rawAccessTokenString);

        final Map<String, dynamic> innerMap = jsonDecode(rawAccessTokenString);
        final String actualToken = innerMap['access_token'] ?? rawAccessTokenString;

        userHiveBox.put(tokenKey, actualToken);
      }
    } catch (e) {
      userHiveBox.put(tokenKey, tokenModel.accessToken ?? '');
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
    userHiveBox.delete(rawTokenKey);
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