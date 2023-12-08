import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/settings/forecast/forecast_widget.dart';
import 'package:step_app/screens/bottomNavigation/settings/withdraw/withdraw_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: getWidth(),
        height: double.infinity,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: ExactAssetImage(
                  ImageUtility.forecastImage,
                ),
                fit: BoxFit.cover)),
        child: SafeArea(
            child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // AppBar(),
              Text(
                "Lorem ipsum dolor sit amet consectetur.",
                style: StyleUtility.ts24white600SoroFBF8FF,
              ),
              sizedboxheight(10.h),
              Text(
                "Lorem ipsum dolor sit amet consectetur. A in aliquet eget dui massa. ",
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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    forecastContainercomman(ImageUtility.averageStepsIcons,
                        "Average Steps:", "7714 Steps/day"),
                    forecastContainercomman(ImageUtility.caloriesBurntIcon,
                        "Average Steps:", "3085.71 Cal/day"),
                    forecastContainercomman(ImageUtility.distanceCoveredIcon,
                        "Average Steps:", "5.79 km/day"),
                    forecastContainercomman(ImageUtility.averageAppUsage,
                        "Average Steps:", "41.57 min/day"),
                  ],
                ),
              ),
              sizedboxheight(30.h),
            ],
          ),
        )),
      ),
    );
  }
}
