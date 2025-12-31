// features/auth/domain/use_cases/login_use_case.dart

import 'package:amltha_ablak/core/errors/failures.dart';
import 'package:amltha_ablak/features/auth/domain/repo/auth_repo.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/user_entity.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<AuthFailure, UserEntity>> call({
    required String email,
    required String password,
  }) async {
    return await repository.login(
      email: email.trim(),
      password: password.trim(),
    );
  }
}