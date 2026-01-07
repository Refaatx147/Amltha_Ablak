import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/core/theme/app_textStyles.dart';

enum SnackType { success, error }

void showAuthSnackBar(
  BuildContext context, {
  required SnackType type,
  required String title,
  String? description,
  String? email,
}) {
  final bool isSuccess = type == SnackType.success;

  final Color bgColor = isSuccess
      ? ColorPalette.logoBackground.withAlpha(240)
      : ColorPalette.logout.withAlpha(240); // أو ColorPalette.errorBackground

  final Color iconColor = isSuccess
      ? ColorPalette.logoIcon
      : ColorPalette.backgroundColor;

  final IconData iconData = isSuccess ? Icons.check_circle : Icons.error_rounded;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Padding(
        padding: [30, 30].p,
        child: Column(
          textDirection: TextDirection.rtl,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title + Icon
            Row(
              textDirection: TextDirection.rtl,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles(
                      size: 14.fz,
                      weight: FontWeight.w600,
                      color: ColorPalette.backgroundColor,
                    ).appTextStyle,
                  ),
                ),
                SizedBox(width: 8.w),
                Icon(
                  iconData,
                  color: iconColor,
                  size: 22.w,
                ),
              ],
            ),
            if (description != null) ...[
              SizedBox(height: 10.h),
              Text(
                description,
                style: AppTextStyles(
                  size: 11.fz,
                  weight: FontWeight.w400,
                  color: ColorPalette.backgroundColor.withAlpha(210),
                ).appTextStyle,
                textDirection: TextDirection.rtl,
              ),
            ],
            if (email != null) ...[
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.all(10.iz),
                decoration: BoxDecoration(
                  color: ColorPalette.logoBackground.withAlpha(
                    isSuccess ? 60 : 30,
                  ),
                  borderRadius: BorderRadius.circular(15.0..br),
                  border: Border.all(
                    color: iconColor.withAlpha(200),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    Text(
                      'البريد الإلكتروني: ',
                      style: AppTextStyles(
                        size: 11.fz,
                        weight: FontWeight.w500,
                        color: ColorPalette.backgroundColor.withAlpha(230),
                      ).appTextStyle,
                    ),
                    Expanded(
                      child: Text(
                        email,
                        style: AppTextStyles(
                          size: 12.fz,
                          weight: FontWeight.w600,
                          color: ColorPalette.backgroundColor,
                        ).appTextStyle,
                        textDirection: TextDirection.ltr,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
      backgroundColor: bgColor,
      duration: const Duration(seconds: 5),
      behavior: SnackBarBehavior.floating,
      margin: [23.5, 25, 23.5, 30].p,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25.0..br),
      ),
      elevation: 8,
      padding: EdgeInsets.zero,

    ),
  );
}
