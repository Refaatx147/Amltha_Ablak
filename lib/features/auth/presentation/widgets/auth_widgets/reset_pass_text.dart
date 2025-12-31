import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class ResetPassText extends StatelessWidget {
  const ResetPassText({super.key});

  @override
  Widget build(BuildContext context) {
    return
    
    
    Container(
     padding:[40,20].p,
     decoration: BoxDecoration(
      
       color:  ColorPalette.logoBackground,
       borderRadius: BorderRadius.circular(40..br),
     ),
     child: Text('نسيت كلمة السر؟', style:  AppTextStyles(size: 14.fz, weight: FontWeight.bold, color: ColorPalette.innerText).appTextStyle),
        );
  }
}