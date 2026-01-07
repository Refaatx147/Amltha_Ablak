// features/auth/presentation/cubit/register/register_state.dart

part of 'register_cubit.dart';

abstract class RegisterState {
  const RegisterState();
}

class RegisterInitial extends RegisterState {
  const RegisterInitial();
}

class RegisterLoading extends RegisterState {
  const RegisterLoading();
}



// ✅ State جديد للـ Email Verification
// class RegisterEmailSent extends RegisterState {
//   final String email;
//   const RegisterEmailSent({required this.email});

// }
class RegisterSuccess extends RegisterState {
  final UserEntity user;

  const RegisterSuccess({required this.user});
}

class RegisterFailure extends RegisterState {
  final String message;

  const RegisterFailure({required this.message});
}
