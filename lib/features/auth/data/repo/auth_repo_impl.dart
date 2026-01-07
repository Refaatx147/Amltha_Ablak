// features/auth/data/repositories/auth_repository_impl.dart

import 'dart:convert';

import 'package:amltha_ablak/core/errors/errors_handler.dart';
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';

import 'package:amltha_ablak/core/errors/failures.dart';
import 'package:amltha_ablak/features/auth/domain/repo/auth_repo.dart';
import 'package:amltha_ablak/features/auth/domain/entities/user_entity.dart';
import 'package:amltha_ablak/features/auth/data/models/user_model.dart';
import 'package:amltha_ablak/features/auth/data/datasources/remote/auth_remote_data_source.dart';
import 'package:amltha_ablak/features/auth/data/datasources/local/auth_local_data_source.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  const AuthRepositoryImpl(
    this._remote,
    this._local,
  );

  @override
  Future<Either<Failure, UserEntity>> register({
    required String name,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    try {
      final UserModel model = await _remote.register(
        name: name,
        email: email,
        phoneNumber: phoneNumber,
        password: password,
      );

      await _local.cacheUser(jsonEncode(model.toJson()));
      await _local.cacheLastEmail(email);

      final entity = model.toEntity();
      return Right(entity);
    } catch (e) {
      return handleException<UserEntity>(e);
    }
  }

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final UserModel model = await _remote.login(
        email: email,
        password: password,
      );

      await _local.cacheUser(jsonEncode(model.toJson()));
      await _local.cacheLastEmail(email);

      return Right(model.toEntity());
    } catch (e) {
      return handleException<UserEntity>(e);
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    try {
      final UserModel model = await _remote.signInWithGoogle();

      await _local.cacheUser(jsonEncode(model.toJson()));
      if (model.email.isNotEmpty) {
        await _local.cacheLastEmail(model.email);
      }

      return Right(model.toEntity());
    } catch (e) {
      return handleException<UserEntity>(e);
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithFacebook() async {
    try {
      final UserModel model = await _remote.signInWithFacebook();

      await _local.cacheUser(jsonEncode(model.toJson()));
      if (model.email.isNotEmpty) {
        await _local.cacheLastEmail(model.email);
      }

      return Right(model.toEntity());
    } catch (e) {
      return handleException<UserEntity>(e);
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await _remote.logout();
      await _local.clearCachedUser();
      return const Right(unit);
    } catch (e) {
      return handleException<Unit>(e);
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    try {
      final model = await _remote.getCurrentUser();

      if (model == null) {
        return const Left(CacheFailure(message: 'No current user'));
      }

      await _local.cacheUser(jsonEncode(model.toJson()));
      if (model.email.isNotEmpty) {
        await _local.cacheLastEmail(model.email);
      }

      return Right(model.toEntity());
    } catch (e) {
      try {
        final cached = await _local.getCachedUser();
        if (cached == null) {
          return const Left(CacheFailure(message: 'No cached user found'));
        }

        final json = jsonDecode(cached) as Map<String, dynamic>;
        final model = UserModel.fromJson(json);
        return Right(model.toEntity());
      } catch (_) {
        return handleException<UserEntity>(e);
      }
    }
  }

  @override
  Future<Either<Failure, Unit>> resetPassword({
    required String email,
  }) async {
    try {
      await _remote.resetPassword(email: email);
      return const Right(unit);
    } catch (e) {
      return handleException<Unit>(e);
    }
  }
}
