import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/color_manger/color_manger.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.text,
    this.color,
    this.validator,
    this.onTap, this.controller,this.suffixIcon,this.obscureText=false
  });

  final String text;
  final Color? color;
  final String? Function(String?)? validator;
  final void Function()? onTap;
final TextEditingController? controller;
final Widget? suffixIcon;
final bool obscureText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller:controller ,
      validator: validator,
      onTap: onTap,
      obscureText: obscureText,

      cursorColor: ColorManager.purple,
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        hintText: text,
        border: InputBorder.none,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32.r),
          borderSide: BorderSide(
            color: color ?? ColorManager.grey.withValues(alpha: 0.3),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32.r),
          borderSide: BorderSide(
            color: color ?? ColorManager.grey.withValues(alpha: 0.3),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32.r),
          borderSide: BorderSide(color: ColorManager.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32.r),
          borderSide: BorderSide(color: ColorManager.red),
        ),
      ),
    );
  }
}
