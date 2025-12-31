import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class   DividerText extends StatelessWidget {
  const DividerText({super.key});



  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
         Expanded(
          child: Divider(color:ColorPalette.logoBackground.withAlpha(150)),
        ),
        Padding(
          padding:16.ph,
          child: Text(
            'أو يمكنك التسجيل عبر',
            style: AppTextStyles(size: 12.fz, weight: FontWeight.w400, color: ColorPalette.logoBackground.withAlpha(150)).appTextStyle,
          ),
        ),
         Expanded(
          child: Divider(color:ColorPalette.logoBackground.withAlpha(150)),
        ),
      ],
    );
  }
}
