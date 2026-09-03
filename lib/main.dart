import 'package:device_preview/device_preview.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/di/injection.dart';
import 'core/helper/lang.dart';
import 'core/helper/local_store.dart';
import 'core/utility/local_storge_key.dart';
import 'my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  configureDependencies();
  await Hive.initFlutter();
  final token = await AppLocalStore.getString(LocalStoreNames.appToken);
  final bool isLoggedIn = token != null && token.isNotEmpty;
  Locale localLang = await Lang.getDefaultOrStoredLocal();
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) {
        return  MyApp(currentLocale: localLang,isLoggedIn:isLoggedIn);
      },
    ),
  );
}
