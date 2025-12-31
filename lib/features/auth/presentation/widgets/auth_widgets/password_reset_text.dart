import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class ForgotPasswordLink extends StatelessWidget {
  final VoidCallback onTap;

  const ForgotPasswordLink({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft, // RTL: left is right
      child: GestureDetector(
        onTap: onTap,
        child: Text(
          'نسيت كلمة المرور؟',
          style: AppTextStyles(size: 12.fz, weight: FontWeight.bold, color: ColorPalette.logoTextFirst).appTextStyle ,
        ),
      ),
    );
  }
}
