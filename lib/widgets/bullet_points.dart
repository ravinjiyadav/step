import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class BulletPoints extends StatelessWidget {
  final String text;
  const BulletPoints({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("• ",
            style: StyleUtility.soraRegularFFFFFTextStyle
                .copyWith(fontSize: 20.sp,color: ColorUtility.color19C5DC)),
        Expanded(
          child: Text(text,
              style: StyleUtility.soraRegularFFFFFTextStyle
                  .copyWith(fontSize: 16.sp)),
        ),
      ],
    );
  }
}
