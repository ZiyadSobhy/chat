import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/resources/color_manger/color_manger.dart';
import '../../../../core/widgets/custom_text.dart';

class CustomGroup extends StatelessWidget {
  const CustomGroup({super.key, this.onTap, required this.groupName, required this.text, required this.time});
  final void Function()? onTap;
  final String groupName ;
  final String text;
  final DateTime time;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap ,
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: ColorManager.grey.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Center(
              child: Padding(
                padding: REdgeInsets.all(8.0),
                child: CustomText(
                  text: groupName[0].toUpperCase(),
                  textStyle: Theme.of(context).textTheme.labelSmall,

                ),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Padding(
              padding: REdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomText(
                        text: groupName,
                        textStyle: Theme.of(context).textTheme.titleMedium,
                      ),
                      Spacer(),
                      CustomText(
                        text:"${time.hour % 12}:${time.minute.toString().padLeft(2, '0')} ${time.hour >= 12 ? 'PM' : 'AM'}",
                        textStyle: Theme.of(context).textTheme.titleSmall,
                      ),

                    ],
                  ),

                  SizedBox(height: 4.h),
                  CustomText(
                    maxLines: 1,
                    textOverflow: TextOverflow.ellipsis,
                    text:text ,
                    textStyle: Theme.of(context).textTheme.titleSmall,

                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
