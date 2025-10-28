import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.onPressed,
    this.widget,
    this.backgroundColor ,
    this.foregroundColor ,
  });

  final void Function()? onPressed;
  final Widget? widget;
  final Color? backgroundColor;
  final Color? foregroundColor;


  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
      ),
      onPressed: onPressed,
      child: widget,
    );
  }
}
