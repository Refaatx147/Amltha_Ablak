import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/flutter_scalify.dart';

class SkipButtonRounded extends StatelessWidget {
  final VoidCallback onTap;

  const SkipButtonRounded({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 50.h, right: 45.w,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding:  [34,15].p,
          decoration: BoxDecoration(
            color: ColorPalette.skipButton,
            borderRadius: BorderRadius.circular(23..br),
          ),
          child: Text(
            'تخطى',
            style: AppTextStyles(size: 15.fz, weight: FontWeight.bold, color: ColorPalette.selectedButton).appTextStyle,
          ),
        ),
      ),
    );
  }
}
