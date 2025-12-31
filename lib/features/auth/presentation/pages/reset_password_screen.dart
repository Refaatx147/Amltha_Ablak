import 'package:amltha_ablak/core/constants/app_assets.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/auth_widgets/reset_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
body:  Container(
  height: double.infinity,
  width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppAssets.loginImage),
            fit: BoxFit.cover,
          ),
        ),
        child:  SafeArea(
          
          child: Center(
            child: Padding(
              padding: 20.p,
              child: Container(
                
                decoration: BoxDecoration(
                  
                  color: ColorPalette.cardAuthColor,
                
                  borderRadius: BorderRadius.circular(30..br),
                ),
                padding:  [30,40].p,
                child: ResetPassForm(),
              ),
            ),
          ),
        ),
)
    );
  }
}