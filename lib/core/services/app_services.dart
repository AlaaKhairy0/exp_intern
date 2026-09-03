import 'dart:convert';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import '../../features/dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../components/alert/custom_alert_contact_us.dart';
import '../components/alert/custom_alert_message.dart';
import '../components/alert/custom_alert_option.dart';
import '../components/request_inspector.dart';
import '../helper/launch_url.dart';
import '../helper/local_store.dart';
import 'dart:io' show InternetAddress, Platform, SocketException, exit;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:developer' as dev;

import '../helper/one_signal.dart';
import '../models/get_app_services_response.dart';
import '../routes/routes.dart';
import '../utility/all_app_words.dart';
import '../utility/app_info.dart';
import '../utility/app_setting.dart';
import '../utility/enums.dart';
import '../utility/local_storge_key.dart';

class AppService {
  static String apikey = "UGFzc05BU0FQSUBOYXNBUElVc2VyMTIzQFBhc3M6TmFzQVBJVXNlcjEyM0B1c2Vy#";
  static String apiRequestHTML = "RequestTemplate,";
  static String platform = getPlatformName();

  ///[actionType] The type of the action get or post
  ///[apiName] The api url name api/controller/method
  ///[body] The data send with post request

  static Future callService({required ActionType actionType, required String apiName, required body}) async {
    Random random = Random();
    int timeX = (1000 + random.nextInt(1000));
    final dio = Dio();
    dynamic response;
    //  var apiUrl = Uri.parse("${AppSetting.serviceURL}$globalLang/${apiName.replaceAll('api/', '')}");

    ///live
    var apiUrl = "${AppSetting.serviceURL}$globalLang/${apiName.replaceAll('api/', '')}";
    await registerDeviceOneSignal();

    var header = {
      "content-type": 'application/json',
      "TimeX": timeX.toString(),
      "cache-control": "no-cache",
      "SignAuth": "$apikey${getSignature(apiUrl, timeX)}",
      "platform": platform,
      "version": '20.20.20',
      // AppInfo.packageInfo.version,
      "source": "1",
      "Accept": 'application/json, text/plain, /',
    };

    if (playerId != null) {
      header.update('playerId', (value) => "playerId", ifAbsent: () => playerId!);
    }

    if (!checkIfNotLogin(apiUrl.toString())) {
      String? token = await getStoredToken();
      if (token != null) {
        header.update('Authorization', (value) => "bearer $token", ifAbsent: () => "bearer $token");
      }
    }
    dev.log(apiUrl.toString(), name: "URL");
    dev.log(json.encode(header).toString(), name: "HEADER");
    dev.log(json.encode(body).toString(), name: "BODY");

    dio.options.headers = header;

    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        try {
          response =
              actionType == ActionType.get ? await dio.get(apiUrl) : await dio.post(apiUrl, data: json.encode(body));
        } on DioException catch (e) {
          if (e.response != null) {
            if (AppSetting.showRequestInspector) {
              allInspectorItems.add(
                InspectorItem(
                    url: apiUrl.toString(),
                    header: json.encode(header).toString(),
                    body: json.encode(body).toString(),
                    status: e.response?.statusCode.toString(),
                    response: e.response.toString(),
                    actionType: actionType.toString()),
              );
            }

            var getResponse = GetResponse.fromJson(json.decode(e.response.toString()));

            /// Record Firebase Crashlytics
            if (getResponse.status != 200 && getResponse.status != 300) {
              FlutterErrorDetails flutterErrorDetails = FlutterErrorDetails(
                exception: "exception in screen ${Get.currentRoute} check api details in keys",
              );
              // FirebaseCrashlytics.instance.recordFlutterFatalError(flutterErrorDetails);
              // FirebaseCrashlytics.instance.setCustomKey(
              //   "URL",
              //   apiUrl.toString(),
              // );
              // FirebaseCrashlytics.instance.setCustomKey(
              //   "HEADER",
              //   json.encode(header).toString(),
              // );
              // FirebaseCrashlytics.instance.setCustomKey(
              //   "BODY",
              //   json.encode(body).toString(),
              // );
              // FirebaseCrashlytics.instance.setCustomKey(
              //   "STATUS CODE",
              //   getResponse.status.toString(),
              // );
              // FirebaseCrashlytics.instance.setCustomKey(
              //   "RESPONSE",
              //   getResponse.data.toString(),
              // );
              // FirebaseCrashlytics.instance.setCustomKey(
              //   "ACTION TYPE",
              //   actionType.toString(),
              // );
            }

            dev.log(getResponse.status.toString(), name: "STATUS CODE");
            dev.log(e.response.toString(), name: "RESULT");

            if (getResponse.status == 401) {
              await response401();
            } else if (getResponse.status == 306) {
              String message = getResponse.message.toString().replaceAll('"', '');
              String msg = message.isNotEmpty && message != 'null' ? message : AppWords.update_new_version_message.tr;
              String urlLink = Platform.isIOS == true
                  ? 'https://apps.apple.com/us/app/enaya/id1491310421'
                  : 'https://play.google.com/store/apps/details?id=com.excprotection.enaya';
              await customAlertOptional(
                title: msg,
                alertType: AlertType.sorry.tr,
                textSecondButton: GlobalWords.close.tr,
                willPopScope: false,
                onTap: () {
                  LaunchUrl.openUrl(url: urlLink);
                  // exit(0);
                },
                onCancel: () {
                  exit(0);
                },
              );

              /// CODE 300 MEAN AMBIGUOUS RESULT
            } else if (getResponse.status == 300) {
              try {
                /// CODE 300.1 MEANS NOTIFY IS SOME THING DONE OR SEND LEAD WITH USER REQUIRE
                if (getResponse.code.toString() == '300.1') {
                  await customAlertOptional(
                    title: getResponse.message,
                    textButton: HourlyTR.create_new_order.tr,
                    alertType: GlobalWords.sorry.tr,
                    onTap: () {
                      if (BlocProvider.of<DynamicStepCubit>(Get.context!, listen: false).serviceType ==
                          ServiceType.hourlyServiceType) {
                        // goToScreenpopAndPushNamed(screenNames: ScreenNames.createLeadHourly);
                      } else {
                        // goToScreenpopAndPushNamed(screenNames: ScreenNames.createLeadIndiv);
                      }
                    },
                    onCancel: () {
                      goBack();
                    },
                  );
                } else if (getResponse.code.toString() == '300.4') {
                  await customAlertContactUs(
                    title: getResponse.message,
                  );
                }

                /// CODE 300.2 MEANS USER IS HAVE CONTRACT NOT PAID - HOURLY CONTRACT
                else if (getResponse.code.toString() == '300.3') {
                  await customAlertOptional(
                      alertType: GlobalWords.sorry.tr,
                      title: getResponse.message.toString(),
                      onTap: () {
                        goToScreenpopAndPushNamed(screenNames: getResponse.location, arguments: getResponse.data);
                      },
                      onCancel: () {
                        goBack();
                      });
                }

                /// حالة مخصصة مع نفاذ فقط
                else if (getResponse.code.toString() == '300.7') {
                  await customAlertMessage(
                      txt: '${getResponse.message}',
                      alertType: AlertType.error.tr,
                      onClick: () {
                        goBack();
                        // goToScreen(screenNames: ScreenNames.goToNafathAppScreen);
                      });

                  /// random code is REJECTED or EXPIRED
                } else if (getResponse.code.toString() == '300.8' || getResponse.code.toString() == '300.9') {
                  await customAlertMessage(
                      txt: '${getResponse.message}',
                      alertType: AlertType.error.tr,
                      onClick: () {
                        goBack();
                        goBack();                      });
                } else {
                  await customAlertMessage(
                      txt: '${getResponse.message}',
                      alertType: AlertType.error.tr,
                      onClick: () {
                        goBack();
                      });
                }
              } catch (_) {}
            } else {
              await customAlertMessage(
                  txt: getResponse.message ?? "",
                  alertType: AlertType.error.tr,
                  onClick: () {
                    goBack();
                  });
            }
            return null;
          }
        }

        if (AppSetting.showRequestInspector) {
          allInspectorItems.add(
            InspectorItem(
                url: apiUrl.toString(),
                header: json.encode(header).toString(),
                body: json.encode(body).toString(),
                status: response.statusCode.toString(),
                response: json.encode(response.data).toString(),
                actionType: actionType.toString()),
          );
        }
        dev.log(response.statusCode.toString(), name: "STATUS CODE");
        dev.log(response.data.toString(), name: "RESULT");

        var result = await responseValue(jsonEncode(response.data), Get.context, checkIfREQUESTHTML(apiUrl));
        return result;
      } else {
        await customAlertMessage(
            alertType: GlobalWords.sorry.tr,
            txt: isArabic ? "برجاء التحقق من خدمة الانترنت" : "Please check the internet service",
            onClick: () {
              goBack();
            });
        return null;
      }
    } catch (e) {
      if (AppSetting.showRequestInspector) {
        allInspectorItems.add(
          InspectorItem(
              url: apiUrl.toString(),
              header: json.encode(header).toString(),
              body: json.encode(body).toString(),
              status: e.toString(),
              response: "Empty",
              actionType: actionType.toString()),
        );
      }
      await customAlertMessage(
          alertType: GlobalWords.found_error.tr,
          txt: GlobalWords.exception_error.tr,
          onClick: () {
            goBack();
          });
      return null;
    }
  }

  static getStoredToken() async {
    String? storedToken = await AppLocalStore.getString(LocalStoreNames.appToken);
    if (storedToken != null) {
      var token = jsonDecode(storedToken);

      return token["access_token"].toString();
    } else {
      return null;
    }
  }

  static registerDeviceOneSignal() async {
    if (playerId == null) {
      String? storedPlayerId = await AppLocalStore.getString(LocalStoreNames.playerId);
      if (storedPlayerId == null) {
        playerId = await OneSignalManager.getDeviceId();
        if (playerId != null) {
          await AppLocalStore.setString(LocalStoreNames.playerId, playerId.toString());
        }
      } else {
        playerId = storedPlayerId;
      }
    }
    dev.log(playerId.toString(), name: "PLAYER ID");
  }

  static checkIfNotLogin(String apiUrl) {
    if (apiUrl.contains('login') ||
        apiUrl.contains('ResetPassword') ||
        apiUrl.contains('ReGenrateCode') ||
        apiUrl.contains('register') ||
        apiUrl.contains('VerifyCode') ||
        apiUrl.contains('ForgotPassword')) {
      return true;
    } else {
      return false;
    }
  }

  Future getRequestExternalUrl(String url) async {
    final dio = Dio();
    try {
      final response = await dio.get(url);
      if (response.statusCode == 200) {
        return response.data;
      } else {
        return null;
      }
    } on SocketException catch (_) {
      return null;
    }
  }

  static String getSignature(url, int key) {
    int x = url.toString().split('/').length;
    int y = url.toString().split('?').length;
    int portion1 = 2 * key;

    portion1 = portion1 + x;
    portion1 = portion1 + y;
    portion1 = portion1 + 8;

    int portion2 = key + x;
    portion2 = portion2 - y;
    portion2 = portion2 - 2;
    int portion3 = portion1 + portion2;
    portion3 = portion3 + 5;
    var portion4 = x + y;
    int sign = portion3 + portion4;
    return sign.toString();
  }

  static responseValue(String response, context, [bool requestHtml = false]) async {
    if (!requestHtml) {
      // ignore: unnecessary_string_escapes
      response = response.replaceAll('/\ ', '"\\\\');
    }

    var getResponse = GetResponse.fromJson(jsonDecode(response));

    if (getResponse.status == 200) {
      var responseResult = jsonDecode(response);
      return jsonEncode(responseResult["data"]);
    }
    return null;
  }

  static response401() async {
    await customAlertOptional(
        title: HourlyTR.mustLoginMessage.tr,
        alertType: AlertType.sorry.tr,
        onTap: processToLogin,
        onCancel: () {
          goBack();
        });
    return null;
  }

  static checkIfREQUESTHTML(apiURL) {
    bool contain = false;
    apiRequestHTML.split(',').forEach((element) {
      contain = apiURL.toString().contains(element);
    });
    return contain;
  }

  static String getPlatformName() {
    if (kIsWeb) {
      return "Android";
    } else {
      return Platform.operatingSystem.toString();
    }
  }
}

processToLogin() {
  goBack();
  // generalData.screenToBack = Get.currentRoute;

  goToScreen(screenNames: ScreenNames.login);
}

enum ActionType { get, post }
