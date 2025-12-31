// features/auth/data/repositories/auth_repository_impl.dart

import 'dart:convert';

import 'package:amltha_ablak/core/errors/failures.dart';
import 'package:amltha_ablak/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';


import 'package:amltha_ablak/features/auth/domain/entities/user_entity.dart';
import 'package:amltha_ablak/features/auth/data/models/user_model.dart';
import 'package:amltha_ablak/features/auth/data/datasources/remote/auth_remote_data_source.dart';
import 'package:amltha_ablak/features/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  const AuthRepositoryImpl(
    this._remote,
    this._local,
  );

  // ───────────────────────── Register ─────────────────────────

  @override
  Future<Either<AuthFailure, UserEntity>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final UserModel model = await _remote.register(
        name: name,
        email: email,
        password: password,
      );

      await _local.cacheUser(jsonEncode(model.toJson()));
      await _local.cacheLastEmail(email);

      final entity = model.toEntity();
      return Right(entity);
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message));
    } 
    
  }

  // ───────────────────────── Login ─────────────────────────

  @override
  Future<Either<AuthFailure, UserEntity>> login({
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
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message));
    }   
  }

  // ──────────────────── Sign in with Google ────────────────────

  @override
  Future<Either<AuthFailure, UserEntity>> signInWithGoogle() async {
    try {
      final UserModel model = await _remote.signInWithGoogle();

      await _local.cacheUser(jsonEncode(model.toJson()));
      if (model.email.isNotEmpty) {
        await _local.cacheLastEmail(model.email);
      }

      return Right(model.toEntity());
    } on AuthException catch (e) {
      return Left( AuthFailure(message: e.message));
    } 
  }

  // ─────────────────── Sign in with Facebook ───────────────────

  @override
  Future<Either<AuthFailure, UserEntity>> signInWithFacebook() async {
    try {
      final UserModel model = await _remote.signInWithFacebook();

      await _local.cacheUser(jsonEncode(model.toJson()));
      if (model.email.isNotEmpty) {
        await _local.cacheLastEmail(model.email);
      }

      return Right(model.toEntity());
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message));
    } 
  }

  // ───────────────────────── Logout ─────────────────────────

  @override
  Future<Either<AuthFailure, Unit>> logout() async {
    try {
      await _remote.logout();
      await _local.clearCachedUser();
      return const Right(unit);
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message));
    } 
  }

  // ───────────────────── Get Current User ─────────────────────

  @override
Future<Either<Failure, UserEntity>> getCurrentUser() async {
  try {
    final model = await _remote.getCurrentUser();
    
    if (model == null) {
      // مفيش user logged in → اعتبره مش لوجين
      return const Left(CacheFailure(message: 'No current user'));
    }

    await _local.cacheUser(jsonEncode(model.toJson()));
    if (model.email.isNotEmpty) {
      await _local.cacheLastEmail(model.email);
    }

    return Right(model.toEntity());
  } on CacheFailure {
      try {
        final cached = await _local.getCachedUser();
        if (cached == null) {
          return const Left(CacheFailure(message: 'No cached user found'));
        }

        final json = jsonDecode(cached) as Map<String, dynamic>;
        final model = UserModel.fromJson(json);
        return Right(model.toEntity());
      } catch (_) {
        return const Left(CacheFailure(message: 'Failed to retrieve cached user'));
      }
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message));
    } 
  }

  // ───────────────────── Reset Password ─────────────────────

  @override
  Future<Either<AuthFailure, Unit>> resetPassword({
    required String email,
  }) async {
    try {
      await _remote.resetPassword(email: email);
      return const Right(unit);
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message));
    }

  }


 
}
