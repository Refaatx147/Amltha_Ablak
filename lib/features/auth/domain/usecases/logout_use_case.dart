// features/auth/domain/use_cases/logout_use_case.dart

import 'package:amltha_ablak/core/errors/failures.dart';
import 'package:amltha_ablak/features/auth/domain/repo/auth_repo.dart';
import 'package:fpdart/fpdart.dart';


class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  Future<Either<AuthFailure, Unit>> call() async {
    return await repository.logout();
  }
}