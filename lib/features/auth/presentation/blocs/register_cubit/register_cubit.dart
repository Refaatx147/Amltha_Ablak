// features/auth/presentation/cubit/register/register_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:amltha_ablak/features/auth/domain/entities/user_entity.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/register_use_case.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase _registerUseCase;

  RegisterCubit(this._registerUseCase) : super(const RegisterInitial());

  Future<void> register({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    emit(const RegisterLoading());

    final result = await _registerUseCase(
      email: email,
      name: name,
      phoneNumber: phoneNumber,
      password: password,
    );

    result.fold(
      (failure) => emit(RegisterFailure(message: failure.message)),
      (user) => emit(RegisterSuccess(user: user)),
    );
  }

  void reset() => emit(const RegisterInitial());
}
