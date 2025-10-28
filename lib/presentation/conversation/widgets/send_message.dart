import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/resources/color_manger/color_manger.dart';
import '../../../core/widgets/custom_text.dart';
class SendMessage extends StatelessWidget {
  final String text;
  final String time;
  final void Function()? onLongPress;

  const SendMessage({super.key, required this.text, required this.time, this.onLongPress});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onLongPress: onLongPress,
      child: Align(
        alignment: Alignment.centerRight,
        child: Padding(
          padding: REdgeInsets.symmetric(vertical: 4),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [ColorManager.purpleB2, ColorManager.purple10],
              ),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(16.r),
                topLeft: Radius.circular(16.r),
                bottomLeft: Radius.circular(16.r),
              ),
            ),
            child: Padding(
              padding: REdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CustomText(
                    text: text,
                    textStyle: Theme.of(context).textTheme.displayMedium,

                  ),
                  SizedBox(height: 4.h),
                  CustomText(
                    text: time,
                    textStyle: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
