import 'dart:async';

import 'package:amltha_ablak/core/constants/app_constants.dart';
import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/auth_cubit/auth_cubit.dart' show AuthCubit, AuthAuthenticated, AuthState, AuthUnauthenticated;
import 'package:amltha_ablak/features/auth/presentation/blocs/onboarding_cubit/onboarding_cubit.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/onboarding_widgets/app_logo.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/splash_widgets/grediant_text.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/splash_widgets/text_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';
import 'package:go_router/go_router.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.logoBackground,
      body: Stack(
        children: [
          // UI الأساسي
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),
                const AppLogo(),
                const GrediantText(),
                SizedBox(height: 280..sbh),
                TextLogo(
                  text: 'شارك تجربتك.. وساعد غيرك',
                  style: AppTextStyles(
                    size: 18.fz,
                    weight: FontWeight.w400,
                    color: ColorPalette.logoTextSecond,
                  ).appTextStyle,
                ),
                SizedBox(height: 60..sbh),
              ],
            ),
          ),

          // 1) الاستماع لحالة AuthCubit
          BlocListener<AuthCubit, AuthState>(
            listenWhen: (previous, current) =>
                current is AuthAuthenticated ||
                current is AuthUnauthenticated,
            listener: (context, state) {
              if (state is AuthAuthenticated) {
                // مستخدم مسجّل دخول بالفعل → روح للـ home
             Timer(Duration(seconds: 4), () => context.go('/home'));
              } else if (state is AuthUnauthenticated) {
                // مش مسجّل دخول → تشيك الـ onboarding
                context.read<OnboardingCubit>().checkOnboardingStatus();
              }
            },
            child: const SizedBox.shrink(),
          ),

          // 2) الاستماع لحالة OnboardingCubit
          BlocListener<OnboardingCubit, OnboardingState>(
            listener: (context, state) {
              if (state is OnboardingFirstTime) {
                // أول مرة يفتح التطبيق → اعرض onboarding
Timer(Duration(seconds: 4), () => context.go(AppRoutes.onboarding),);

              } else if (state is OnboardingAlreadySeen) {
                // شافها قبل كده → على طول login
Timer(Duration(seconds: 4), () => context.go(AppRoutes.login),);
              }
            },
            child: const SizedBox.shrink(),
          ),

         
        ],
      ),
    );
  }
}
