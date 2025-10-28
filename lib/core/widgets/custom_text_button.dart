import 'package:flutter/material.dart';
class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.text,
    this.onPressed,
    this.fontWeight,
    this.color,
    this.fontSize,
    this.textStyle
  });

  final String text;
  final void Function()? onPressed;
  final FontWeight? fontWeight;
  final Color? color;
  final double? fontSize;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: textStyle,
      ),
    );
  }
}
