import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class PageIndicator extends StatelessWidget {
  final int totalPages;
  final int currentPage;

  const PageIndicator({
    super.key,
    required this.totalPages,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    return  Positioned(
      top: 675.h,
      left: 185.w,
      child:  Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (index) {
        return Container(
          margin: 4.ph,
          width: 8.w,
          height: 8.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: index == currentPage
                ? ColorPalette.logoIcon
                : ColorPalette.nonSelectedItemsColor,
          ),
        );
      }),
     ) );
  }
}
