import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/splash_widgets/text_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart' show ResponsiveExtension;

class GrediantText extends StatelessWidget {
  const GrediantText({super.key});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
  blendMode: BlendMode.srcIn,
  shaderCallback: (bounds) => LinearGradient(
    colors: [ColorPalette.bottomTextFirst, ColorPalette.bottomTextSecond],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  ).createShader(bounds),
  child:TextLogo(
       text:   'عملتها قبلك',
          style: AppTextStyles(size: 25.fz, weight: FontWeight.bold,color: ColorPalette.logoTextFirst).appTextStyle,
          
        ),
);
  }
}