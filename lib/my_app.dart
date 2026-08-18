import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'core/components/request_inspector.dart';
import 'core/di/injection.dart';
import 'core/helper/lang.dart';
import 'core/routes/routes.dart';
import 'core/utility/app_theme.dart';
import 'features/address/presentation/cubit/address_cubit.dart';
import 'features/dynamic_steps/cubit/dynamic_step_cubit.dart';
import 'features/dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

class MyApp extends StatelessWidget {
  final Locale? currentLocale;

  const MyApp({super.key, this.currentLocale});

  @override
  Widget build(BuildContext context) {
    final bool isLoggedIn = LocalStorage.isTokenValid();
    final String initialRoute =
    isLoggedIn ? ScreenNames.main : ScreenNames.login;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => instance<DynamicStepsCubit>()),
        BlocProvider(create: (context) => instance<DynamicStepCubit>()),
        BlocProvider(create: (context) => instance<AddressCubit>()),
      ],
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: ScreenUtilInit(
          designSize: const Size(414, 896),
          builder: (context, child) => GetMaterialApp(
            debugShowCheckedModeBanner: false,
            locale: currentLocale,
            fallbackLocale: const Locale('ar'),
            translations: Lang(),
            supportedLocales: Lang.locales,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            routes: appRoutes(context),
            initialRoute: initialRoute,
            theme: appTheme,
            navigatorObservers: [routeObserver],
            builder: (context, child) {
              return Scaffold(
                backgroundColor: Colors.transparent,
                body: Stack(
                  children: [
                    child!,
                    Positioned(
                      left: 0,
                      bottom: 0,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 20.h,
                          horizontal: 10.w,
                        ),
                        child: const RequestInspector(),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}