import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;

  const AuthButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 53.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor:ColorPalette.logoTextFirst,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25..br),
          ),
          elevation: 0,
          disabledBackgroundColor: ColorPalette.backgroundColor,
        ),
        child: isLoading
            ?  SizedBox(
                width: 24.w,
                height: 24.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2.w,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    ColorPalette.logoTextFirst,
                  ),
                ),
              )
            : Text(
                text,
                style:  AppTextStyles(size: 13.fz, weight: FontWeight.bold, color: ColorPalette.selectedButton).appTextStyle,
              ),
      ),
    );
  }
}
