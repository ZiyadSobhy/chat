import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/resources/color_manger/color_manger.dart';
import '../../../core/widgets/custom_text.dart';

class ReceiveMessage extends StatelessWidget {
  final String text;
  final String time;

  const ReceiveMessage({super.key, required this.text, required this.time});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: REdgeInsets.symmetric(vertical: 4),
        child: Container(
          decoration: BoxDecoration(
            color: ColorManager.lightGrey.withValues(alpha: 0.5),
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(16.r),
              topLeft: Radius.circular(16.r),
              bottomRight: Radius.circular(16.r),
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
    );
  }
}
