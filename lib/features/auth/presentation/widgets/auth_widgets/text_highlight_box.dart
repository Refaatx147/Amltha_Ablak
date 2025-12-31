import 'package:flutter/material.dart';
import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class EmailHighlightBox extends StatelessWidget {
  final String email;

  const EmailHighlightBox({
    super.key,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: [12, 16].p,
      decoration: BoxDecoration(
        color: ColorPalette.cardAuthColor.withAlpha(200),
        borderRadius: BorderRadius.circular(25..br),
      ),
      child: Padding(
        padding: 10.ph,
        child: Text(
          email,
          textAlign: TextAlign.center,
          style: AppTextStyles(
            size: 14.fz,
            weight: FontWeight.w700,
            color: ColorPalette.selectedButton,
          ).appTextStyle,
        ),
      ),
    );
  }
}
