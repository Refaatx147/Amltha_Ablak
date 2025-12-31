// core/injection/injection_container.dart

import 'package:amltha_ablak/features/auth/presentation/blocs/auth_cubit/auth_cubit.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/login_cubit/login_cubit.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/onboarding_cubit/onboarding_cubit.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/register_cubit/register_cubit.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/reset_cubit/reset_password_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amltha_ablak/shared/services/local_storage_service.dart';

import 'package:amltha_ablak/features/auth/data/datasources/remote/auth_remote_data_source.dart';
import 'package:amltha_ablak/features/auth/data/datasources/remote/auth_remote_data_source_impl.dart';
import 'package:amltha_ablak/features/auth/data/datasources/local/auth_local_data_source.dart';
import 'package:amltha_ablak/features/auth/data/datasources/local/auth_local_data_source_impl.dart';

import 'package:amltha_ablak/features/auth/data/repo/auth_repo_impl.dart';
import 'package:amltha_ablak/features/auth/domain/repo/auth_repo.dart';

import 'package:amltha_ablak/features/auth/domain/usecases/login_use_case.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/register_use_case.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/logout_use_case.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/sign_in_with_facebook.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/reset_password_use_case.dart';


final getIt = GetIt.instance;

class InjectionContainer {
  static Future<void> initialize() async {
    await _registerCoreDependencies();
    await _registerAuthDependencies();
    await _registerPlacesDependencies();
    await _registerProfileDependencies();
  }

  // ───────────────── Core Dependencies ─────────────────

  static Future<void> _registerCoreDependencies() async {
    final sharedPrefs = await SharedPreferences.getInstance();
    getIt.registerLazySingleton<SharedPreferences>(() => sharedPrefs);

    // لو LocalStorageService بيعتمد على SharedPreferences
    getIt.registerLazySingleton<LocalStorageService>(
      () => LocalStorageServiceImpl(sharedPreferences: sharedPrefs),
    );
  }

  // ───────────────── Auth Feature ─────────────────

  static Future<void> _registerAuthDependencies() async {
    // DataSources
    getIt.registerLazySingleton<AuthRemoteDataSource>(
      () => const AuthRemoteDataSourceImpl(),
    );

    getIt.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl(getIt<LocalStorageService>()),
    );

    // Repository
    getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        getIt<AuthRemoteDataSource>(),
        getIt<AuthLocalDataSource>(),
      ),
    );

    // UseCases
    getIt.registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(getIt<AuthRepository>()),
    );

    getIt.registerLazySingleton<RegisterUseCase>(
      () => RegisterUseCase(getIt<AuthRepository>()),
    );

    getIt.registerLazySingleton<LogoutUseCase>(
      () => LogoutUseCase(getIt<AuthRepository>()),
    );

    getIt.registerLazySingleton<GetCurrentUserUseCase>(
      () => GetCurrentUserUseCase(getIt<AuthRepository>()),
    );

    getIt.registerLazySingleton<SignInWithGoogle>(
      () => SignInWithGoogle(getIt<AuthRepository>()),
    );

    getIt.registerLazySingleton<SignInWithFacebook>(
      () => SignInWithFacebook(getIt<AuthRepository>()),
    );

    getIt.registerLazySingleton<ResetPasswordUseCase>(
      () => ResetPasswordUseCase(getIt<AuthRepository>()),
    );

    // ───────────── Cubits ─────────────

    // Global auth state (Splash, Home, Profile...)
    getIt.registerSingleton<AuthCubit>(
      AuthCubit(
        getIt<GetCurrentUserUseCase>(),
        getIt<LogoutUseCase>(),
      ),
    );

    // Global onboarding state (Splash + OnboardingPage)
    getIt.registerLazySingleton<OnboardingCubit>(
      () => OnboardingCubit(getIt<AuthLocalDataSource>()),
    );

    // Screen-specific cubits (AuthPage + ResetPasswordPage)
    getIt.registerFactory<RegisterCubit>(
      () => RegisterCubit(getIt<RegisterUseCase>()),
    );

    getIt.registerFactory<LoginCubit>(
      () => LoginCubit(
        getIt<LoginUseCase>(),
        getIt<SignInWithGoogle>(),
        getIt<SignInWithFacebook>(),
      ),
    );

    getIt.registerFactory<ResetPasswordCubit>(
      () => ResetPasswordCubit(getIt<ResetPasswordUseCase>()),
    );
  }

  // ───────────────── Places Feature ─────────────────

  static Future<void> _registerPlacesDependencies() async {}

  // ───────────────── Profile Feature ─────────────────

  static Future<void> _registerProfileDependencies() async {}
}
