// features/auth/presentation/cubit/onboarding/onboarding_state.dart

part of 'onboarding_cubit.dart';

abstract class OnboardingState {
  const OnboardingState();
}

class OnboardingInitial extends OnboardingState {
  const OnboardingInitial();
}

class OnboardingLoading extends OnboardingState {
  const OnboardingLoading();
}

class OnboardingFirstTime extends OnboardingState {
  const OnboardingFirstTime();
}

class OnboardingAlreadySeen extends OnboardingState {
  const OnboardingAlreadySeen();
}

class OnboardingCompleted extends OnboardingState {
  const OnboardingCompleted();
}

// ✅ State جديد للـ Skip من أي شاشة
// class OnboardingSkipped extends OnboardingState {
//   const OnboardingSkipped();
// }

class OnboardingError extends OnboardingState {
  final String message;
  const OnboardingError({required this.message});
}
