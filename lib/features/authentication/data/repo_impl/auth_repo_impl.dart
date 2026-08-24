import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/local_storage/local_storage.dart';
import '../../../../core/network/error/exception.dart';
import '../../../../core/network/error/failure.dart';
import '../../../../core/network/error/repo_error_handler.dart';
import '../../domain/repo/auth_repo.dart';
import '../data_source/auth_data_source.dart';
import '../models/login_response_model.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, UserData>> login({
    required String userName,
    required String password,
    bool? rememberMe,
  }) async {
    return repositoryHandler(() async {
      final response = await _remoteDataSource.login(
        userName: userName,
        password: password,
        rememberMe: rememberMe,
      );

      if (response.status == 200 && response.data != null) {
        final UserData userData = response.data!;

        final TokenModel? tokenModel = userData.token;
        final String crmUserId = userData.user?.crmUserId ?? '';

        if (tokenModel != null) {
          LocalStorage.saveToken(tokenModel);
        }

        if (crmUserId.isNotEmpty) {
          LocalStorage.saveCrmUserId(crmUserId);
        }

        return userData;
      } else {
        throw ServerException(
          response.message ?? 'فشل تسجيل الدخول، يرجى المحاولة لاحقاً',
        );
      }
    });
  }
}