import 'package:dartz/dartz.dart';
import '../../../../core/network/error/failure.dart';
import '../../data/models/login_response_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserData>> login({
    required String userName,
    required String password,
    bool? rememberMe,
  });
}
