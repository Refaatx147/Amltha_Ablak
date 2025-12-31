import 'package:amltha_ablak/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/flutter_scalify.dart';

class AppLogo extends StatelessWidget {
 
  
  const AppLogo({
    super.key, 
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.splashLogo, // Your origami bird logo
      width: 260.w,
      height: 170.h,
      fit: BoxFit.fitWidth,
      cacheWidth: 260.w.toInt(), // decode at displayed width to reduce memory usage
      cacheHeight: 170.h.toInt()  ,
    );
  }
}