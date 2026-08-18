import 'package:dio/dio.dart';
import 'package:exp_intern_app/core/network/api_endpoints.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/base/base_response_model.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/error/data_source_error_handler.dart';
import '../models/login_model.dart';
import '../models/login_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<BaseResponseModel<UserData>> login({
    required String userName,
    required String password,
    bool? rememberMe,
  });
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient _dioClient;

  AuthRemoteDataSourceImpl(this._dioClient);

  @override
  Future<BaseResponseModel<UserData>> login({
    required String userName,
    required String password,
    bool? rememberMe,
  }) async {
    return remoteDataSourceHandler(() async {
      final requestModel = LoginModel(
        userName: userName,
        password: password,
        rememberMe: rememberMe,
      );

      final response = await _dioClient.post(
        ApiEndpoints.login,
        data: requestModel.toJson(),
        options: Options(extra: {'requiresAuth': false}),
      );

      return BaseResponseModel<UserData>.fromJson(
        response.data,

        (json) => UserData.fromJson(json),
      );
    });
  }
}
