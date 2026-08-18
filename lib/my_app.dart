import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/local_storage/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'core/config/app_config.dart';
import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/routes_manager.dart';
import 'core/widgets/request_item.dart';
import 'features/address/presentation/cubit/address_cubit.dart';
import 'features/dynamic_steps/cubit/dynamic_step_cubit.dart';
import 'features/dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppConfig.currentLang = context.locale;

    final bool isLoggedIn = LocalStorage.isTokenValid();

    final String initialRoute = isLoggedIn
        ? RoutesManager.main
        : RoutesManager.login;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => instance<DynamicStepsCubit>()),
        BlocProvider(create: (context) => instance<DynamicStepCubit>()),
        BlocProvider(create: (context) => instance<AddressCubit>()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: RoutesManager.router,
        initialRoute: initialRoute,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.light,
        navigatorObservers: [routeObserver],
        navigatorKey: Get.key,
        builder: (context, child) {
          return Scaffold(
            resizeToAvoidBottomInset: false,
            body: child,
            floatingActionButton: const RequestItem(),
          );
        },
      ),
    );
  }
}
