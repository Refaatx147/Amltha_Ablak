import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';

class AuthTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final int maxLines;
  final bool isPassword;  
  const AuthTextField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
 required   this.prefixIcon,
    this.maxLines = 1,
     required this.isPassword ,
     
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,      
      children: [
        Text(
          label,
          style: AppTextStyles(size: 13.5.fz, weight: FontWeight.bold, color: ColorPalette.logoBackground).appTextStyle,
        ),
         SizedBox(height: 8.h),
        FormField<String>(

          initialValue: controller?.text,
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          builder: (field) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TextFormField(
                  textInputAction: TextInputAction.next,
                  style: AppTextStyles(size: 14.fz, weight: FontWeight.w500, color: ColorPalette.innerTextField).appTextStyle,
                  onTapOutside: (event) {
                    FocusScope.of(context).unfocus();
                  },
                  onTapUpOutside: (event) {
                    FocusScope.of(context).unfocus();
                  },
                  obscureText: isPassword ? true : false,
                  controller: controller,
                  keyboardType: keyboardType,
                  maxLines: maxLines,
                  textAlign: TextAlign.right,
                  onChanged: (v) => field.didChange(v),
                  decoration: InputDecoration(
                   
                    // keep hint direction and text
                    hintTextDirection: TextDirection.rtl,
                    hintText: hint,
                    hintStyle: AppTextStyles(size: 13.5.fz, weight: FontWeight.w400, color: ColorPalette.innerTextField).appTextStyle,
                    prefixIcon : prefixIcon,
                    filled: true,
                    fillColor: ColorPalette.backgroundColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20..br),
                      borderSide: const BorderSide(color: ColorPalette.backgroundColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20..br),
                      borderSide: const BorderSide(color: ColorPalette.backgroundColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20..br),
                      borderSide: BorderSide(
                        color: ColorPalette.backgroundColor,
                        width: 2.w,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20..br),
                      borderSide: const BorderSide(color: ColorPalette.logout),
                    ),
                    // prevent default errorText rendering; we'll render it manually below
                    errorText: null,
                    contentPadding: [16,12].p,
                  ),
                ),
                if (field.hasError)
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: Text(
                      field.errorText ?? '',
                      textAlign: TextAlign.right,
                      style: AppTextStyles(size: 12.fz, weight: FontWeight.w400, color: ColorPalette.logout).appTextStyle,
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
