import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../components/Text/custom_text.dart';
import '../components/button/button.dart';
import '../utility/all_app_words.dart';
import '../utility/app_theme.dart';

// ─── State ──────────────────────────────────────────────────────────────────

bool _checkListener = true;
StreamSubscription<InternetConnectionStatus>? _subscription;
Timer? _restartTimer;

// ─── Lifecycle observer ──────────────────────────────────────────────────────

class _ConnectivityLifecycleObserver extends WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      // App going to background → stop listening so we never receive
      // the false "disconnected" event that the checker emits on resume.
      _stopListening();
    } else if (state == AppLifecycleState.resumed) {
      // Wait for the checker to stabilise before we start listening again.
      _restartTimer?.cancel();
      _restartTimer = Timer(const Duration(milliseconds: 1500), _startListening);
    }
  }
}

final _lifecycleObserver = _ConnectivityLifecycleObserver();

// ─── Public API ──────────────────────────────────────────────────────────────

/// Call once (e.g. in onReady) to start monitoring.
void getConnectivity() {
  WidgetsBinding.instance.addObserver(_lifecycleObserver);
  _startListening();
}

// ─── Internal ────────────────────────────────────────────────────────────────

void _startListening() {
  _subscription?.cancel();
  _subscription =
      InternetConnectionChecker().onStatusChange.listen(_onStatusChange);
}

void _stopListening() {
  _restartTimer?.cancel();
  _subscription?.cancel();
  _subscription = null;
}

void _onStatusChange(InternetConnectionStatus status) {
  switch (status) {
    case InternetConnectionStatus.connected:
      if (_checkListener) {
        _checkInternetAction();
      }
      break;

    case InternetConnectionStatus.disconnected:
      _checkListener = true;
      _noInternetScreen();
      break;
  }
}

Future<void> _checkInternetAction() async {
  try {
    FocusScope.of(Get.context!).requestFocus(FocusNode());
  } catch (_) {}

  final result = await InternetConnectionChecker().hasConnection;
  if (!result) {
    _checkListener = true;
  }
}

// ─── No-internet dialog ──────────────────────────────────────────────────────

Future<bool?> _noInternetScreen() async {
  return showGeneralDialog(
    context: Get.context!,
    barrierColor: Colors.black12.withOpacity(0.6),
    barrierDismissible: true,
    barrierLabel: 'Dialog',
    transitionDuration: const Duration(milliseconds: 100),
    pageBuilder: (_, __, ___) {
      return SizedBox.expand(
        child: WillPopScope(
          onWillPop: () async => false,
          child: Scaffold(
            body: SizedBox(
              height: 1.sh,
              width: 1.sw,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImage.no_connection,
                    height: 150.h,
                    width: 150.w,
                  ),
                  SizedBox(height: 10.h),
                  CustomText(
                    text: GlobalWords.no_internet_header.tr,
                    fontFamily: AppFonts.fontRegular,
                    fontSize: 18.sp,
                    color: AppColors.black,
                  ),
                  SizedBox(height: 10.h),
                  Padding(
                    padding: EdgeInsets.only(left: 50.w, right: 50.w),
                    child: CustomButton(
                      onPressed: () {
                        _checkListener = false;
                        _checkInternetAction();
                      },
                      text: GlobalWords.no_internet_btn.tr,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
