// features/auth/data/datasources/remote/auth_remote_data_source_impl.dart

// ignore_for_file: avoid_print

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
    required String phoneNumber,
  }) async {
    try {
      print('🔄 Starting registration for: $email');

      final authResponse = await SupabaseService.auth.signUp(
        email: email,
        password: password,
      );

      final user = authResponse.user;

      if (user == null) {
        throw const ServerException(message: 'فشل إنشاء الحساب');
      }

      print('✅ Auth created with ID: ${user.id}');

      await SupabaseService.client.from('users').insert({
        'id': user.id,
        'email': email,
        'name': name,
        'phone_number': phoneNumber,
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      });

      print('✅ User data saved in database');

      return UserModel(
        id: user.id,
        name: name,
        email: email,
        phoneNumber: phoneNumber,
        avatarUrl: null,
        lastActiveAt: DateTime.now(),
        notificationPreferences: const NotificationPreferencesModel(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    } on AuthException catch (e) {
      print('❌ Auth Error: ${e.message}');
      throw ServerException(message: e.message);
    } on PostgrestException catch (e) {
      print('❌ Database Error: ${e.message}');
      throw ServerException(message: 'خطأ في حفظ البيانات: ${e.message}');
    } catch (e) {
      print('❌ Unexpected Error: $e');
      throw ServerException(message: 'حدث خطأ غير متوقع: $e');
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

      final userData = await SupabaseService.client
          .from('users')
          .select()
          .eq('id', user.id)
          .single();

      return UserModel.fromJson(userData);
    } on AuthException catch (e) {
      print('❌ Auth Error: ${e.message}');
      throw UnauthorizedException(message: e.message);
    } on PostgrestException catch (e) {
      print('❌ Database Error: ${e.message}');
      throw ServerException(message: 'خطأ في جلب البيانات: ${e.message}');
    } catch (e) {
      print('❌ Unexpected Error: $e');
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

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = SupabaseService.auth.currentUser;
      if (user == null) {
        return null;
      }

      final userData = await SupabaseService.client
          .from('users')
          .select()
          .eq('id', user.id)
          .single();

      return UserModel.fromJson(userData);
    } catch (_) {
      return null;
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

      try {
        final userData = await SupabaseService.client
            .from('users')
            .select()
            .eq('id', user.id)
            .single();

        return UserModel.fromJson(userData);
      } on PostgrestException {
        await SupabaseService.client.from('users').insert({
          'id': user.id,
          'email': user.email,
          'name': user.userMetadata?['full_name'] ?? '',
          'avatar_url': user.userMetadata?['avatar_url'],
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });

        return UserModel(
          id: user.id,
          name: user.userMetadata?['full_name'] ?? '',
          email: user.email ?? '',
          phoneNumber: '',
          avatarUrl: user.userMetadata?['avatar_url'],
          lastActiveAt: DateTime.now(),
          notificationPreferences: const NotificationPreferencesModel(),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      }
    } catch (e) {
      print('❌ Google sign-in error: $e');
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

      try {
        final userData = await SupabaseService.client
            .from('users')
            .select()
            .eq('id', user.id)
            .single();

        return UserModel.fromJson(userData);
      } on PostgrestException {
        await SupabaseService.client.from('users').insert({
          'id': user.id,
          'email': user.email,
          'name': user.userMetadata?['full_name'] ?? '',
          'avatar_url': user.userMetadata?['avatar_url'],
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });

        return UserModel(
          id: user.id,
          name: user.userMetadata?['full_name'] ?? '',
          email: user.email ?? '',
          phoneNumber: '',
          avatarUrl: user.userMetadata?['avatar_url'],
          lastActiveAt: DateTime.now(),
          notificationPreferences: const NotificationPreferencesModel(),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      }
    } catch (e) {
      print('❌ Facebook sign-in error: $e');
      throw const ServerException();
    }
  }
}
