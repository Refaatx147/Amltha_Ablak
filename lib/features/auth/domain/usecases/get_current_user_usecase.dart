// features/auth/domain/use_cases/get_current_user_use_case.dart

import 'package:amltha_ablak/core/errors/failures.dart';
import 'package:amltha_ablak/features/auth/domain/repo/auth_repo.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/user_entity.dart';

class GetCurrentUserUseCase {
  final AuthRepository repository;

  GetCurrentUserUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call() async {
    return await repository.getCurrentUser();
  }
}