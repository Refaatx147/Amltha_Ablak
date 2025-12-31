import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:amltha_ablak/core/network/supabase_service.dart';
import 'package:amltha_ablak/features/auth/data/models/user_model.dart';
import 'package:amltha_ablak/core/errors/exceptions.dart';

import '../../datasources/remote/auth_remote_data_source.dart';

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl();

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await SupabaseService.auth.signUp(
        email: email,
        password: password,
        data: {
          'name': name,
        },
      );

      final user = response.user;

      if (user == null) {
        return UserModel(
          id: '',
          name: name,
          email: email,
          avatarUrl: null,
          lastActiveAt: DateTime.now(),
          notificationPreferences: const NotificationPreferencesModel(),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      }

      final model = UserModel.fromSupabaseUser(user);

      return model.name.isEmpty ? model.copyWith(name: name) : model;
    } on AuthException catch (e) {
      throw ServerException(message: e.message);
    } catch (_) {
      throw const ServerException();
    }
  }

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await SupabaseService.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final user = response.user ?? SupabaseService.auth.currentUser;
      if (user == null) throw const UnauthorizedException();

      return UserModel.fromSupabaseUser(user);
    } on AuthException {
      throw const UnauthorizedException();
    } catch (_) {
      throw const ServerException();
    }
  }

  @override
  Future<void> logout() async {
    try {
      await SupabaseService.auth.signOut();
    } on AuthException catch (e) {
      throw ServerException(message: e.message);
    } catch (_) {
      throw const ServerException();
    }
  }

 // Remote DataSource
@override
Future<UserModel?> getCurrentUser() async {
  try {
    final user = SupabaseService.auth.currentUser;
    if (user == null) {
      return null;  // مفيش user → مش لوجين (عادي)
    }
    return UserModel.fromSupabaseUser(user);
  } catch (_) {
    return null;  // أي error → اعتبره مش لوجين
  }
}


  @override
  Future<void> resetPassword({required String email}) async {
    try {
      await SupabaseService.auth.resetPasswordForEmail(email);
    } on AuthException catch (e) {
      throw ServerException(message: e.message);
    } catch (_) {
      throw const ServerException();
    }
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      await SupabaseService.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: null, 
      );

      final user = SupabaseService.auth.currentUser;
      if (user == null) {
        throw const UnauthorizedException();
      }

      return UserModel.fromSupabaseUser(user);
    } catch (_) {
      throw const ServerException();
    }
  }

  @override
  Future<UserModel> signInWithFacebook() async {
    try {
      await SupabaseService.auth.signInWithOAuth(
        OAuthProvider.facebook,
        redirectTo: null,
      );

      final user = SupabaseService.auth.currentUser;
      if (user == null) {
        throw const UnauthorizedException();
      }

      return UserModel.fromSupabaseUser(user);
    } catch (_) {
      throw const ServerException();
    }
  }
}
