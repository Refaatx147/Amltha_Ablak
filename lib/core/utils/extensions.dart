import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';

// String Extensions
extension StringExtensions on String {
  String get capitalizeFirst {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
  
  bool get isArabic {
    return RegExp(r'[\u0600-\u06FF]').hasMatch(this);
  }
}

// Context Extensions
extension ContextExtensions on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? ColorPalette.logout : ColorPalette.logoBackground,
      ),
    );
  }
}

// List Extensions
extension ListExtensions<T> on List<T> {
  List<T> get unique {
    return toSet().toList();
  }
}