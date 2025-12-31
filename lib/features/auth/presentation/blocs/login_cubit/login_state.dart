// features/auth/presentation/cubit/login/login_state.dart

part of 'login_cubit.dart';

abstract class LoginState {
  const LoginState();
}

class LoginInitial extends LoginState {
  const LoginInitial();
}

class LoginLoading extends LoginState {
  const LoginLoading();
}

class LoginSuccess extends LoginState {
  final UserEntity user;

  const LoginSuccess({required this.user});
}

class LoginFailure extends LoginState {
  final String message;

  const LoginFailure({required this.message});
}
