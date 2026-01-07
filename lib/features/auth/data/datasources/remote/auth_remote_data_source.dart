import 'package:amltha_ablak/features/auth/data/models/user_model.dart';
import 'package:amltha_ablak/core/errors/exceptions.dart';

/// Remote data source contract for authentication-related network operations.
///
/// Implementations should throw [ServerException], [UnauthorizedException],
/// or other [AppException] subclasses on failure.
abstract class AuthRemoteDataSource {
	/// Register a new user on the remote server and return the created user model.
	///
	/// Throws [ServerException] on server errors.
	Future<UserModel> register({
		required String name,
		required String email,
		required String password,
    required String phoneNumber,
	});

	/// Login with email and password and return the authenticated user model.
	///
	/// Throws [UnauthorizedException] when credentials are invalid and
	/// [ServerException] on server errors.
	Future<UserModel> login({
		required String email,
		required String password,
	});

	/// Logout the current user on the remote server.
	///
	/// Throws [ServerException] on failure.
	Future<void> logout();

	/// Fetch the current authenticated user from the remote server.
	///
	/// Throws [UnauthorizedException] if the user is not authenticated.
	Future<UserModel?> getCurrentUser();

	/// Trigger a password reset for the given email (e.g. send reset email).
	///
	/// Throws [ServerException] on failure.
	Future<void> resetPassword({required String email});


    Future<UserModel> signInWithGoogle();
  Future<UserModel  > signInWithFacebook();
}

