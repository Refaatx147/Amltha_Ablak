import 'package:amltha_ablak/core/constants/app_constants.dart';
import 'package:flutter/widgets.dart';

/// Provides shared text styles used across the app.
class AppTextStyles {
  final double size;
  final FontWeight weight;
  final Color  color;

  AppTextStyles({required this.size, required this.weight, required this.color});

    TextStyle get appTextStyle => TextStyle(fontSize: size, fontWeight: weight, color: color,fontFamily: AppConstants.appFont);
}