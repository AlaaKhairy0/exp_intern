import '../../data/models/login_response_model.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final UserData loginResponse;
  AuthSuccess(this.loginResponse);
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}