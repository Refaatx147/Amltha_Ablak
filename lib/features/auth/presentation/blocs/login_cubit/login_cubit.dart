// features/auth/presentation/cubit/login/login_cubit.dart

import 'package:amltha_ablak/core/errors/failures.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/sign_in_with_facebook.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:amltha_ablak/features/auth/domain/entities/user_entity.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/login_use_case.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase _loginUseCase;
  final SignInWithGoogle _signInWithGoogleUseCase;
  final SignInWithFacebook _signInWithFacebookUseCase;

  LoginCubit(
    this._loginUseCase,
    this._signInWithGoogleUseCase,
    this._signInWithFacebookUseCase,
  ) : super(const LoginInitial());

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(const LoginLoading());

    final result = await _loginUseCase(
      email: email, password: password
    );

    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (user) => emit(LoginSuccess(user: user)),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(const LoginLoading());

    final result = await _signInWithGoogleUseCase();

    result.fold(
      (failure) {
        if(failure is AuthFailure)
        {
          emit(LoginFailure(message: 'خطأ في البريد الالكتروني او كلمة السر'));
        }
         }
         ,

      (user) 
      { emit(LoginSuccess(user: user)); }
    );
  }

  Future<void> signInWithFacebook() async {
    emit(const LoginLoading());

    final result = await _signInWithFacebookUseCase();

    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (user) => emit(LoginSuccess(user: user)),
    );
  }

  void reset() => emit(const LoginInitial());
}
