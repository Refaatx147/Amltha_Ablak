import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class AuthTabBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTabChanged;

  const AuthTabBar({
    super.key,
    required this.currentIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:[13].p,
      decoration: BoxDecoration(
        border: Border.all(color: ColorPalette.logoBackground.withAlpha(50)),
        color: ColorPalette.backgroundColor,
        borderRadius: BorderRadius.circular(40..br),
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          _TabItem(
                        label: 'تسجيل دخول',
            isActive: currentIndex == 0,
            onTap: () => onTabChanged(0),
          ),
          SizedBox(width: 12.w),
          _TabItem(
            label: 'إنشاء حساب',
            isActive: currentIndex == 1,
            onTap: () => onTabChanged(1),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: 14.pv,
          decoration: BoxDecoration(
            color: isActive ? ColorPalette.logoBackground : ColorPalette.backgroundColor,
            borderRadius: BorderRadius.circular(30..br),
          ),
          child: Center(
            child: Text(
              label,
              style: isActive
                  ? AppTextStyles(size: 14.fz, weight: FontWeight.bold, color: ColorPalette.innerText).appTextStyle : AppTextStyles(size: 14.fz, weight: FontWeight.bold, color: ColorPalette.logoBackground).appTextStyle
            ),
          ),
        ),
      ),
    );
  }
}
