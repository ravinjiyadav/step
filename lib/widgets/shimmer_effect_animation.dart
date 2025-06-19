import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:step_app/utilities/color_utility.dart';

class ShimmerEffectAnimation extends StatelessWidget {
  const ShimmerEffectAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      color: Colors.grey,
      enabled: true,
      direction: const ShimmerDirection.fromLTRB(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Container(
          height: 80.h,
          padding: EdgeInsets.all(12.sp),
          margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: ColorUtility.color000000,
            borderRadius: BorderRadius.circular(8.sp),
            border: Border.all(color: ColorUtility.colorF5F5F5.withAlpha(30)),
          ),
        ),
      ),
    );
  }
}

class ShimmerEffectWithListView extends StatelessWidget {
  const ShimmerEffectWithListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, i) {
        return ShimmerEffectAnimation();
      },
    );
  }
}
