import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class ProgressBarWidget extends StatelessWidget {
  final int stepIndex;
  final String quetionText;
  final String titleText;
  const ProgressBarWidget(
      {super.key,
      required this.stepIndex,
      required this.quetionText,
      required this.titleText});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(
            5,
            (index) => Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 2),
                height: 6.h,
                width: 61.w,
                decoration: BoxDecoration(
                  color: index == stepIndex
                      ? ColorUtility.color5C69E1
                      : ColorUtility.color434343,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 10.h,
        ),
        Text(
          'Question $quetionText of 5',
          style:
              StyleUtility.soraRegularE8E8E8TextStyle.copyWith(fontSize: 10.sp),
        ),
        SizedBox(
          height: 24.h,
        ),
        Text(
          titleText,
          style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(fontSize: 24.sp),
        ),
        SizedBox(
          height: 10.h,
        ),
        Text(
          'This information will be used for personalizing your experience & services across Stepmint Platform.',
          style:
              StyleUtility.soraRegularE8E8E8TextStyle.copyWith(fontSize: 12.sp),
        ),
      ],
    );
  }
}
