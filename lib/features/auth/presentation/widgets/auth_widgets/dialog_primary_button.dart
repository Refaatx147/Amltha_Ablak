import 'package:flutter/material.dart';
import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class DialogPrimaryButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;

  const DialogPrimaryButton({
    super.key,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25..br),
        ),
        padding: 13.p,
        elevation: 0,
      ),
      child: Text(
        text,
        style: AppTextStyles(
          size: 13.fz,
          weight: FontWeight.bold,
          color: textColor,
        ).appTextStyle,
      ),
    );
  }
}
