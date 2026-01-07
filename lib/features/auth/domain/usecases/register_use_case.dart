// features/auth/domain/use_cases/register_use_case.dart

import 'package:fpdart/fpdart.dart';
import 'package:amltha_ablak/core/errors/failures.dart';
import 'package:amltha_ablak/features/auth/domain/entities/user_entity.dart';
import 'package:amltha_ablak/features/auth/domain/repo/auth_repo.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call({
    required String name,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        phoneNumber.isEmpty) {
      return left(
        const ValidationFailure(message: 'جميع الحقول مطلوبة'),
      );
    }

    if (password.length < 6) {
      return left(
        const ValidationFailure(
            message: 'كلمة المرور يجب أن تكون 6 أحرف على الأقل'),
      );
    }

    return await repository.register(
      name: name.trim(),
      email: email.trim().toLowerCase(),
      phoneNumber: phoneNumber.trim(),
      password: password.trim(),
    );
  }
}
