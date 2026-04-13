import 'package:client/core/network/api_result.dart';
import 'package:client/features/auth/data/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;

  AuthCubit(this._repository) : super(const AuthState.initial());

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(const AuthState.loading());
    final result = await _repository.login(
      email: email,
      password: password,
    );
    result.when(
      success: (response) async {
        emit(
          AuthState.success(
            user: response.user,
            accessToken: response.accessToken,
            refreshToken: response.refreshToken,
          ),
        );
      },
      failure: (apiError) => emit(
        AuthState.failure(
          apiError.message ?? 'Login failed',
        ),
      ),
    );
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(const AuthState.loading());

    final result = await _repository.signUp(
      name: name,
      email: email,
      password: password,
    );

    result.when(
      success: (response) async {
        emit(
          AuthState.success(
            user: response.user,
            accessToken: response.accessToken,
            refreshToken: response.refreshToken,
          ),
        );
      },
      failure: (apiError) => emit(
        AuthState.failure(
          apiError.message ?? 'Sign up failed',
        ),
      ),
    );
  }
}
