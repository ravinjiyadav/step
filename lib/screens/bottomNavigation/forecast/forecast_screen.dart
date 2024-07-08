// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/forecast/forecast_controller.dart';
import 'package:step_app/screens/bottomNavigation/forecast/forecast_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class ForecastScreen extends StatelessWidget {
  ForecastScreen({super.key, this.isComeFromBottomNavBar = false});
  bool isComeFromBottomNavBar;
  final ForecastController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: isComeFromBottomNavBar
          ? appbarOnlyTitleCenter("Forecast")
          : appbarOnlyTitleCenter("Forecast",
              isBackBtnShow: true, centerTitle: false),
      body: Container(
        width: getWidth(),
        height: double.infinity,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: ExactAssetImage(
                  ImageUtility.forecastImage,
                ),
                fit: BoxFit.cover)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Center(
                child: Column(
                  children: [
                    Text(
                      "Weekly Wellness Forecast:",
                      style: StyleUtility.ts24white600SoroFBF8FF,
                    ),
                    sizedboxheight(10.h),
                    Text(
                      "Get ready to conquer the week ahead! Set your sights higher and strive to exceed these goals.Let's make this week your healthiest yet!",
                      style: StyleUtility.ts16white400SoroFBF8FF
                          .copyWith(fontSize: 14.sp),
                    ),
                    sizedboxheight(40.h),
                    Container(
                      width: 343.w,
                      height: 297.h,
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.0),
                          gradient: LinearGradient(
                              colors: ColorUtility.borderButtonColor80opacity)),
                      child: Obx(
                        () => controller.isLoading.value
                            ? circleProgressIndCustom()
                            : Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  forecastContainercomman(
                                      ImageUtility.averageStepsIcons,
                                      "Average Steps:",
                                      "${controller.userforecastModel.value.stepsPerDay} Steps/day"),
                                  forecastContainercomman(
                                      ImageUtility.caloriesBurntIcon,
                                      "Calories Burned:",
                                      "${controller.userforecastModel.value.minCaloriesPerDay} Cal/day"),
                                  forecastContainercomman(
                                      ImageUtility.distanceCoveredIcon,
                                      "Distance Covered:",
                                      "${controller.userforecastModel.value.distancePerDay} km/day"),
                                  forecastContainercomman(
                                      ImageUtility.averageAppUsage,
                                      "Average App Usage:",
                                      "${controller.userforecastModel.value.averageAppUsagePerDay} min/day"),
                                ],
                              ),
                      ),
                    ),
                  ],
                ),
              ),
              sizedboxheight(30.h),
            ],
          ),
        ),
      ),
    );
  }
}
