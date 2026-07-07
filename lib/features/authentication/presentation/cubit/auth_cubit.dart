import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/repo/auth_repo.dart';
import 'auth_state.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;

  AuthCubit(this._authRepository) : super(AuthInitial());

  Future<void> login({
    required String email,
    required String password,
    bool? rememberMe,
  }) async {
    emit(AuthLoading());

    final result = await _authRepository.login(
      userName: email,
      password: password,
      rememberMe: rememberMe,
    );

    result.fold(
          (failure) => emit(AuthError(failure.message)),

          (loginResponse) => emit(AuthSuccess(loginResponse)),
    );
  }
}