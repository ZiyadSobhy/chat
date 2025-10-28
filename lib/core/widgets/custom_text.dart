import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.backgroundColor,
    this.textStyle,
    this.textOverflow,
    this.maxLines
  });

  final String text;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final  TextOverflow? textOverflow;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: textStyle
      ,
      textDirection: TextDirection.ltr,
      overflow: textOverflow,
      maxLines: maxLines,
    );
  }
}
