import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widgets/custom_text.dart';


class UpperRow extends StatelessWidget {
  const UpperRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.comment),
        SizedBox(width: 4.w),
        CustomText(
          text: 'ChatConnect',
          textStyle: Theme.of(context).textTheme.bodyLarge,

        ),
      ],
    );
  }
}
