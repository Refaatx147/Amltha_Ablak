import 'package:amltha_ablak/features/auth/domain/entities/user_entity.dart';
import 'package:amltha_ablak/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';

@lazySingleton
class SignInWithFacebook {
  final AuthRepository repository;

  SignInWithFacebook(this.repository);

  Future<Either<AuthFailure, UserEntity>> call() async {
    return await repository.signInWithFacebook();
  }
}
