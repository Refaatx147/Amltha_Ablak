import 'package:flutter/material.dart';

class ResponsiveValues {
  static double width(BuildContext context, double percent) =>
      MediaQuery.of(context).size.width * percent;

  static double height(BuildContext context, double percent) =>
      MediaQuery.of(context).size.height * percent;
}
