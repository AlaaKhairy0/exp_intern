import '../../data/models/login_response_model.dart';

abstract class AuthRepository {
  Future<UserData?> login({
    required String userName,
    required String password,
    bool? rememberMe,
  });
}