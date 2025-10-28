import 'package:chat/core/resources/color_manger/color_manger.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/custom_text.dart';

class AddUser extends StatelessWidget {
  const AddUser({super.key, this.onChanged,this.value, required this.name, required this.email});

  final void Function(bool?)? onChanged;
  final String  name;
  final bool? value ;
  final String email;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  REdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Checkbox(value: value, onChanged: onChanged),
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person_add, color: Colors.grey, size: 30.sp),
            ),
            SizedBox(width: 16.w),
            Column(
              children: [
                CustomText(
                  text: name,
                  textStyle: Theme.of(context).textTheme.headlineMedium,

                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: email,
                  textStyle: Theme.of(context).textTheme.headlineMedium,
                  // color: Colors.black,
                  // fontSize: FontSizeManger.fontSize12,
                ),
              ],
            ),
            Spacer(),
            value==true?  Icon( Icons.check, color: ColorManager.purple10, size: 32.sp) :SizedBox(),
          ],
        ),
      ),
    );
  }
}
