import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class ContinueButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const ContinueButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 740.h,
      left: 41.w,
      child: SizedBox(
        
        width: 330.ui,
        height: 58.ui,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorPalette.selectedButton,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
            elevation: 0,
          ),
          child: Text(
            textAlign: TextAlign.center,
            text,
        style: AppTextStyles(size: 18.fz, weight: FontWeight.bold, color: ColorPalette.innerText.withAlpha(230)).appTextStyle,
          ),
        ),
      ),
    );
  }
}
