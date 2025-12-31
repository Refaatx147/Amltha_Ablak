import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class OnboardingImage extends StatelessWidget {
  final String imagePath;

  const OnboardingImage({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.only(bottomRight: Radius.circular( 40.r), bottomLeft: Radius.circular(40.r)),
      child: Image.asset(
        imagePath,
        height: 540.h,
        width: double.infinity,
        fit: BoxFit.cover,
        cacheHeight: 540.h.toInt(),
      ),
    );
  }
}
