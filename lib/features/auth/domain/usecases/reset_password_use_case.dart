import 'package:amltha_ablak/core/errors/failures.dart';
import 'package:amltha_ablak/features/auth/domain/repo/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class ResetPasswordUseCase {  
   final AuthRepository repository;
  ResetPasswordUseCase(this.repository);
  Future<Either<AuthFailure, Unit>> call({required String email}) async {
    return repository.resetPassword(email: email);
  }
}
   