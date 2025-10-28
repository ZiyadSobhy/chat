import 'package:chat/core/resources/color_manger/color_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widgets/custom_text.dart';

class ReceiveMessageGroup extends StatelessWidget {
  const ReceiveMessageGroup({
    super.key,
    required this.text,
    required this.name,
    required this.time,
  });

  final String text;
  final String name;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  REdgeInsets.all(8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: name,
              textStyle: Theme.of(context).textTheme.titleSmall,

            ),
            SizedBox(height: 4.h),
            Container(
              decoration: BoxDecoration(
                color: ColorManager.lightGrey.withValues(alpha: 0.5),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(16.r),
                  topLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                ),
              ),
              child: Padding(
                padding:  REdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    SizedBox(height: 4.h),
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
            )
          ],
        ),
      ),
    );
  }
}
