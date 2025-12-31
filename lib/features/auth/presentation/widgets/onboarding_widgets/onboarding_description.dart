import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class OnboardingDescription extends StatelessWidget {
  final String description;

  const OnboardingDescription({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Text(
      description,
      style: AppTextStyles(size: 17.fz, weight: FontWeight.w400, color: ColorPalette.selectedButton).appTextStyle,
      textAlign: TextAlign.center,
    );
  }
}
