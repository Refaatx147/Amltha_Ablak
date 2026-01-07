// features/auth/domain/repositories/auth_repository.dart

import 'package:amltha_ablak/core/errors/failures.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {

  Future<Either<Failure, UserEntity>> register({
    required String name,
    required String email,
    required String password, required String phoneNumber,
  });
  
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signInWithGoogle();
Future<Either<Failure, UserEntity>> signInWithFacebook();

  
  Future<Either<Failure, Unit>> logout();
  
  Future<Either<Failure, UserEntity>> getCurrentUser();
  
  

  
  Future<Either<Failure, Unit>> resetPassword({required String email});
  
  
  
}