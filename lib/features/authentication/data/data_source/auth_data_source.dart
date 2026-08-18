import 'dart:convert';
import 'package:injectable/injectable.dart';
import '../../../../core/services/app_services.dart';

import '../../../../core/utility/api_endpoints.dart';
import '../models/login_model.dart';
import '../models/login_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserData?> login({
    required String userName,
    required String password,
    bool? rememberMe,
  });
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserData?> login({
    required String userName,
    required String password,
    bool? rememberMe,
  }) async {
    final requestModel = LoginModel(
      userName: userName,
      password: password,
      rememberMe: rememberMe,
    );

    final responseData = await AppService.callService(
      actionType: ActionType.post,
      apiName: ApiEndpoints.login,
      body: requestModel.toJson(),
    );

    if (responseData != null) {
      final Map<String, dynamic> parsedJson = json.decode(responseData);
      return UserData.fromJson(parsedJson);
    }

    return null;
  }
}