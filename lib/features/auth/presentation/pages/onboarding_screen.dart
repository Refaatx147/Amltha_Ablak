import 'package:amltha_ablak/core/constants/app_constants.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/onboarding_cubit/onboarding_cubit.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/onboarding_widgets/screen_indicator.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/onboarding_widgets/skip_rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/onboarding_data.dart';
import '../widgets/onboarding_widgets/onboarding_card.dart';
import '../widgets/onboarding_widgets/continue_button.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToNextPage() {
    if (_currentPage < OnboardingData.screens.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    } else {
      context.read<OnboardingCubit>().completeOnboarding();
    }
  }

  void _skipOnboarding() {
    context.read<OnboardingCubit>().completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.backgroundColor,
      body: 
      // ✅ لفّ كل شي بـ BlocListener
      BlocListener<OnboardingCubit, OnboardingState>(
        listener: (context, state) {
          if (state is OnboardingCompleted ) {
            context.go(AppRoutes.login);
          }
        },
        child: SafeArea(
          child: Stack(
            children: [
              PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: OnboardingData.screens.length,
                itemBuilder: (context, index) {
                  final screen = OnboardingData.screens[index];
                  return OnboardingCard(
                    imagePath: screen['image']!,
                    title: screen['title']!,
                    description: screen['description']!,
                  );
                },
              ),
              SkipButtonRounded(onTap: _skipOnboarding),
              PageIndicator(
                totalPages: OnboardingData.screens.length,
                currentPage: _currentPage,
              ),
              SizedBox(height: 20.h),
              ContinueButton(
                text: OnboardingData.screens[_currentPage]['buttonText']!,
                onPressed: _goToNextPage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
