import 'package:amltha_ablak/core/constants/app_assets.dart';
import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/auth_widgets/text_highlight_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

import 'dialog_primary_button.dart';

class SuccessDialog extends StatelessWidget {
  final String title;
  final String message;
  final String email;
  final VoidCallback onRetryTap;
  final VoidCallback onCloseTap;

  const SuccessDialog({
    super.key,
    required this.title,
    required this.message,
    required this.email,
    required this.onRetryTap,
    required this.onCloseTap,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // لو حابب overlay هنا خفيف:
          GestureDetector(onTap: onCloseTap,),

          Container(
            margin: 10.ph,
            decoration: BoxDecoration(
              color: ColorPalette.backgroundColor,
              borderRadius: BorderRadius.circular(25..br),
              boxShadow: [
                BoxShadow(
                  color: ColorPalette.navigationBarColor.withAlpha(100),
                  blurRadius: 15..br,
                  offset: Offset(0, 10.w),
                ),
                BoxShadow(
                  color: ColorPalette.navigationBarColor.withAlpha(100),
                  blurRadius: 15..br,
                  offset: Offset(0, 10.w),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: [30].p,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icon
                    ClipRRect(
                      child: Image.asset(
                        AppAssets.resetIconSuccess,
                        width: 80.w,
                        height: 80.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 18.h),

                    // Title
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: AppTextStyles(
                        size: 18.fz,
                        weight: FontWeight.bold,
                        color: ColorPalette.selectedButton,
                      ).appTextStyle,
                    ),
                    SizedBox(height: 18.h),

                    // Message
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: AppTextStyles(
                        size: 14.fz,
                        weight: FontWeight.w400,
                        color: ColorPalette.selectedButton.withAlpha(150),
                      ).appTextStyle,
                    ),
                    SizedBox(height: 18.h),

                    // Email Box (Reusable)
                    EmailHighlightBox(email: email),
                    SizedBox(height: 16.h),

                    // Sub message
                    Text(
                      'قم بتفحص بريدك الآن',
                      textAlign: TextAlign.center,
                      style: AppTextStyles(
                        size: 13.fz,
                        weight: FontWeight.w500,
                        color: ColorPalette.selectedButton,
                      ).appTextStyle,
                    ),
                    SizedBox(height: 25.h),

                    // Buttons Row (Reusable Button widget)
                    Row(
                      children: [
                        Expanded(
                          child: DialogPrimaryButton(
                            text: 'إعادة إرسال',
                            backgroundColor: ColorPalette.bottomTextFirst,
                            textColor: ColorPalette.selectedButton,
                            onPressed: onRetryTap,
                          ),
                        ),
                        SizedBox(width: 15.w),
                        Expanded(
                          child: DialogPrimaryButton(
                            text: 'إغلاق',
                            backgroundColor: ColorPalette.logoBackground,
                            textColor: ColorPalette.innerText,
                            onPressed: onCloseTap,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
