import 'package:device_preview/device_preview.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/di/injection.dart';
import 'core/helper/lang.dart';
import 'my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  configureDependencies();
  await Hive.initFlutter();

  Locale localLang = await Lang.getDefaultOrStoredLocal();
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) {
        return  MyApp(currentLocale: localLang);
      },
    ),
  );
}
