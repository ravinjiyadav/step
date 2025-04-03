import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

class ExpansionContainerList extends StatelessWidget {
  final String title;
  final String subTitle;
  const ExpansionContainerList(
      {super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          width: getWidth(),
          decoration: BoxDecoration(
            border: Border.all(
              color: ColorUtility.colorFFFFF.withValues(alpha: 0.2)
            ),
              color: ColorUtility.bgColor,
              gradient: LinearGradient(colors: ColorUtility.borderButtonColor),
              borderRadius: borderRadiuscircular(6.r)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: StyleUtility.soraRegularDBDBDBTextStyle
                    .copyWith(fontSize: 14.sp),
              ),
              Text(
                subTitle,
                style: StyleUtility.soraRegularDBDBDBTextStyle
                    .copyWith(fontSize: 14.sp),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 10.h,
        )
      ],
    );
  }
}
