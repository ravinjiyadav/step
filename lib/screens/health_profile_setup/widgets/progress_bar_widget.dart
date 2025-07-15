import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class ProgressBarWidget extends StatelessWidget {
  final int stepIndex; // current step, 0-based
  final int totalSteps; // total number of steps
  final String quetionText; // usually current step + 1
  final String titleText;
  final String? subText;

  const ProgressBarWidget({
    super.key,
    required this.stepIndex,
    required this.totalSteps,
    required this.quetionText,
    required this.titleText,
    this.subText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Dynamic progress bar generation
        Row(
          children: List.generate(
            totalSteps,
            (index) => Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                height: 6.h,
                decoration: BoxDecoration(
                  color: index <= stepIndex
                      ? ColorUtility.color5C69E1 // filled
                      : ColorUtility.color434343, // unfilled
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 10.h),

        /// Progress text
        Text(
          'Question $quetionText of $totalSteps',
          style: StyleUtility.soraRegularE8E8E8TextStyle.copyWith(
            fontSize: 10.sp,
          ),
        ),
        SizedBox(height: 24.h),

        /// Title
        Text(
          titleText,
          style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(fontSize: 24.sp),
        ),
        SizedBox(height: 10.h),

        /// Subtitle (optional)
        Text(
          subText ??
              'This information will be used for personalizing your experience & services across Stepmint Platform.',
          style: StyleUtility.soraRegularE8E8E8TextStyle.copyWith(
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}
