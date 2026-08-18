import 'dart:convert';
import 'package:injectable/injectable.dart';
import '../../../../core/helper/local_store.dart';
import '../../../../core/utility/local_storge_key.dart';
import '../../domain/repo/auth_repo.dart';
import '../data_source/auth_data_source.dart';
import '../models/login_response_model.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<UserData?> login({
    required String userName,
    required String password,
    bool? rememberMe,
  }) async {
    final userData = await _remoteDataSource.login(
      userName: userName,
      password: password,
      rememberMe: rememberMe,
    );

    if (userData != null) {
      await storeUserDataAndToken(userData: userData);
    }

    return userData;
  }

  Future<void> storeUserDataAndToken({required UserData userData}) async {
    if (userData.token != null) {
      await AppLocalStore.setString(LocalStoreNames.appToken, userData.token!);
    }
    if (userData.user != null) {
      await AppLocalStore.setString(
        LocalStoreNames.userData,
        json.encode(userData.user?.toJson()),
      );
    }
  }
}