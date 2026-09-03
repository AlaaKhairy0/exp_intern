import 'dart:convert';
import 'package:exp_intern_app/core/helper/local_store.dart';
import 'package:exp_intern_app/core/utility/local_storge_key.dart';

class LocalStorage {
  static Future<String?> getCrmUserId() async {
    final String? userJsonString = await AppLocalStore.getString(LocalStoreNames.userData);

    if (userJsonString != null && userJsonString.isNotEmpty) {
      final Map<String, dynamic> userMap = json.decode(userJsonString);

      return userMap['crmUserId'] ;
    }

    return null;
  }
}