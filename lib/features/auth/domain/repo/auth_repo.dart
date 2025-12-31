// features/auth/domain/repositories/auth_repository.dart

import 'package:amltha_ablak/core/errors/failures.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {

  Future<Either<AuthFailure, UserEntity>> register({
    required String name,
    required String email,
    required String password,
  });
  
  Future<Either<AuthFailure, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<AuthFailure, UserEntity>> signInWithGoogle();
Future<Either<AuthFailure, UserEntity>> signInWithFacebook();

  
  Future<Either<AuthFailure, Unit>> logout();
  
  Future<Either<Failure, UserEntity>> getCurrentUser();
  
  

  
  Future<Either<AuthFailure, Unit>> resetPassword({required String email});
  
  
  
}