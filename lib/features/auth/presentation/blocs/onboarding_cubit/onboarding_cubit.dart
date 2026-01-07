// features/auth/presentation/cubit/onboarding/onboarding_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:amltha_ablak/features/auth/data/datasources/local/auth_local_data_source.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final AuthLocalDataSource _local;

  OnboardingCubit(this._local) : super(const OnboardingInitial());

  /// تُستخدم في SplashScreen:
  /// تشيك هل نعرض Onboarding ولا نروح على طول Login.
  Future<void> checkOnboardingStatus() async {
    emit(const OnboardingLoading());
    try {
      final hasSeen = await _local.hasSeenOnboarding();
      if (hasSeen) {
        emit(const OnboardingAlreadySeen());
      } else {
        emit(const OnboardingFirstTime());
      }
    } catch (e) {
      emit(OnboardingError(message: e.toString()));
    }
  }

  /// تُستخدم في آخر صفحة من الـ Onboarding:
  /// تحفظ إن اليوزر شاف الـ onboarding مرة واحدة.
  Future<void> completeOnboarding() async {
    emit(const OnboardingLoading());
    try {
      await _local.seeOnboarding(true);
      emit(const OnboardingCompleted());
    } catch (e) {
      emit(OnboardingError(message: e.toString()));
    }
  }

  
  // // ✅ التخطي من أي شاشة
  // Future<void> skipOnboarding() async {
  //   await _local.seeOnboarding(true);
  //   emit(const OnboardingSkipped());  // state مختلف
  // }

  void reset() => emit(const OnboardingInitial());
}
