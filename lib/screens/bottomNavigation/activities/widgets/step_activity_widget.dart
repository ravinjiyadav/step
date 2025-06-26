import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_screen.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class StepActivityWidget extends StatelessWidget {
  final ActivitiesController controller;
  StepActivityWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10.h),
        Obx(
          () => Row(
            children: [
              GestureDetector(
                onTap: () async {
                  await controller.onClickTab(ActivityTab.week);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.0),
                    gradient: controller.tabSelected.value == ActivityTab.week
                        ? pinkGradient
                        : disableGradient,
                  ),
                  child: Obx(() {
                    return Text(
                      "Week",
                      style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: controller.tabSelected.value == ActivityTab.week
                            ? ColorUtility.whiteColor
                            : ColorUtility.colorDBDBDB,
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(width: 10.w),
              GestureDetector(
                onTap: () async {
                  await controller.onClickTab(ActivityTab.month);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.0),
                    gradient: controller.tabSelected.value == ActivityTab.month
                        ? pinkGradient
                        : disableGradient,
                  ),
                  child: Text(
                    "Month",
                    style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: controller.tabSelected.value == ActivityTab.month
                          ? ColorUtility.whiteColor
                          : ColorUtility.colorDBDBDB,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 15.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                children: [
                  ActivityDataWidget(
                    boldText: true,
                    image: ImageUtility.stepIcon,
                    title: 'Steps',
                    subTitle:
                        "${controller.activityWeekMonthModel.value.totalSteps} Steps",
                  ),
                  SizedBox(height: 8.h),
                  ActivityDataWidget(
                    image: ImageUtility.goalIcon,
                    title: 'Daily Goal',
                    subTitle:
                        "${controller.activityWeekMonthModel.value.totalGoal} Steps",
                  ),
                  SizedBox(height: 8.h),
                  ActivityDataWidget(
                    image: ImageUtility.calenderIcon,
                    title: 'Date',
                    subTitle: CommonMethod.getDate(DateTime.now()),
                  ),
                  SizedBox(height: 8.h),
                  // ),
                  ActivityDataWidget(
                    image: ImageUtility.avgDistanceIcon,
                    title: 'Avg Daily Distance',
                    subTitle:
                        controller.activityWeekMonthModel.value.distanceAverage,
                  ),
                ],
              ),
            ),
          ],
        ),
        barChart(controller),
      ],
    );
  }
}
