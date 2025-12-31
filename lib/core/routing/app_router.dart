// core/routing/app_router.dart
import 'package:amltha_ablak/core/injection/injection_container.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/auth_cubit/auth_cubit.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/onboarding_cubit/onboarding_cubit.dart';
import 'package:amltha_ablak/features/auth/presentation/pages/home_screen.dart';
import 'package:amltha_ablak/features/auth/presentation/pages/login_register_screen.dart';
import 'package:amltha_ablak/features/auth/presentation/pages/onboarding_screen.dart';
import 'package:amltha_ablak/features/auth/presentation/pages/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
   GoRoute(
  path: '/splash',
  builder: (context, state) {
    // use BlocProvider.value for singletons from getIt to avoid BlocProvider
    // closing the cubit instance (which causes `Cannot emit after close`).
    final authCubit = getIt<AuthCubit>()..checkAuthStatus();
    final onboardingCubit = getIt<OnboardingCubit>();

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: authCubit),
        BlocProvider.value(value: onboardingCubit),
      ],
      child: const SplashScreen(),
    );
  },
),

    GoRoute(
      path: '/login',
      builder: (context, state) => const AuthPage(index: 0),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const AuthPage(index: 1),
    ),
   GoRoute(
  path: '/onboarding',
  builder: (context, state) {
    // provide the existing singleton without letting BlocProvider close it
    return BlocProvider.value(
      value: getIt<OnboardingCubit>(),
      child: const OnboardingPage(),
    );
  },
),
    GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
  ],
  redirect: (context, state) {
    // Add your redirection logic here if needed
    return null;
  },
);
