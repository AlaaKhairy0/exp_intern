import 'package:device_preview/device_preview.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/constants/hive_box_constants.dart';
import 'core/di/injection.dart';
import 'generated/codegen_loader.g.dart';
import 'my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  configureDependencies();
  await Hive.initFlutter();
  await Hive.openBox(HiveBoxConstants.userHiveBox);

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      assetLoader: const CodegenLoader(),
      startLocale: Locale('ar'),
      child: DevicePreview(
        enabled: !kReleaseMode,
        builder: (context) {
          return const MyApp();
        },
      ),
    ),
  );
}
