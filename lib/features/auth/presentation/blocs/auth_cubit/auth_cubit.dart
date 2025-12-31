// features/auth/presentation/cubit/auth/auth_cubit.dart

import 'package:amltha_ablak/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:amltha_ablak/features/auth/domain/entities/user_entity.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/logout_use_case.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final GetCurrentUserUseCase _getCurrentUserUseCase;
  final LogoutUseCase _logoutUseCase;

  AuthCubit(
    this._getCurrentUserUseCase,
    this._logoutUseCase,
  ) : super(const AuthInitial());

  /// يتنادى في SplashScreen عشان يحدد هل اليوزر authenticated ولا لا
  Future<void> checkAuthStatus() async {
    emit(const AuthLoading());

    final result = await _getCurrentUserUseCase();

    result.fold(
      (_) => emit(const AuthUnauthenticated()),
      (user) => emit(AuthAuthenticated(user: user)),
    );
  }

  /// Logout بسيط
  Future<void> logout() async {
    emit(const AuthLoading());

    final result = await _logoutUseCase();

    result.fold(
      (failure) => emit(AuthLogoutFailure(message: failure.message)),
      (_) => emit(const AuthUnauthenticated()),
    );
  }

  /// لو حصل تحديث لبيانات اليوزر (مثلاً في profile)
  void updateUser(UserEntity user) {
    emit(AuthAuthenticated(user: user));
  }
}
