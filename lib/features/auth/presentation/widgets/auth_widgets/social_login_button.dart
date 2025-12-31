import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class SocialLoginButton extends StatelessWidget {
  final String label;
  final Widget icon;
  final VoidCallback onPressed;

  const SocialLoginButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52.h,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: ColorPalette.cardAuthColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25..br),
          ),
          backgroundColor:ColorPalette.otherWaysButton.withAlpha(70),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
             SizedBox(width: 10.w),
            Text(
              label,
              style: AppTextStyles(size: 14.fz, weight: FontWeight.bold, color: ColorPalette.logoBackground).appTextStyle,
            ),
          ],
        ),
      ),
    );
  }
}
