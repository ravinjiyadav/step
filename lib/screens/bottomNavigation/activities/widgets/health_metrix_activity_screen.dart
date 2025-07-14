import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

class HealthMetrixActivityScreen extends StatelessWidget {
  final ActivitiesController controller;

  const HealthMetrixActivityScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final data = controller.calculateHealthMetrix.value.data;
      if (!controller.isFetchOnce.value) {
        return SizedBox(height: 200.h, child: circleProgressIndCustom());
      }
      if (data == null || data.isEmpty) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50.h),
            SizedBox(
              height: 250.h,
              child: Image.asset(ImageUtility.healthMetrixImage),
            ),
            SizedBox(height: 20.h),
            Text(
              'Activate your Health Matrix for personalized insights by updating your health profile!',

              textAlign: TextAlign.center,
              style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 30.h),
            GestureDetector(
              onTap: () {
                Routes.updateHealthProfileScreen();
              },
              child: Container(
                width: 200.w,
                padding: EdgeInsets.all(8.h),
                decoration: BoxDecoration(
                  color: ColorUtility.color151A23,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: Text(
                    "Update Now",
                    textAlign: TextAlign.center,
                    style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                      fontSize: 14.sp,
                      color: ColorUtility.color41D2FF,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 30.h),
          InkWell(
            onTap: () {
              Routes.bmiDetailScreen();
            },
            child: HealthMetrixCommonContainer(
              image: ImageUtility.bmiIcon,
              title: data.bmi?.title ?? '',
              value: data.bmi?.value.toString() ?? '',
              textUnit: data.bmi?.category ?? '',
              isActive: true,
              isActiveColor: (data.bmi?.category == 'Underweight')
                  ? ColorUtility.colorFCE400
                  : (data.bmi?.category == 'Normal')
                  ? ColorUtility.color1C8137
                  : (data.bmi?.category ?? '') == 'Overweight'
                  ? Colors.orangeAccent
                  : ColorUtility.colorBC2020,
            ),
          ),
          SizedBox(height: 20.h),
          InkWell(
            onTap: () {
              Routes.bmrDetailScreen();
            },
            child: HealthMetrixCommonContainer(
              image: ImageUtility.bmrIcon,
              title: data.bmr?.title ?? '',
              value:
                  controller.calculateHealthMetrix.value.data?.bmr?.value
                      .toString() ??
                  '',
              textUnit: 'Kcal/day',
              isActive: true,
            ),
          ),
          SizedBox(height: 20.h),
          HealthMetrixCommonContainer(
            image: ImageUtility.caloriIcon,
            title:
                controller.calculateHealthMetrix.value.data?.tdee?.title ?? '',
            value: data.tdee?.value.toString() ?? '',
            textUnit: 'Kcal/day',
            isActive: false,
          ),
          SizedBox(height: 20.h),

          HealthMetrixCommonContainer(
            image: ImageUtility.targetIcon,
            title: data.goal?.title ?? '',
            value: data.goal?.dailyCalories?.toString() ?? '',
            textUnit: 'Kcal/day',
            isActive: false,
          ),
        ],
      );
    });
  }
}

class HealthMetrixCommonContainer extends StatelessWidget {
  final String image;
  final String title;
  final String value;
  final String textUnit;
  final bool isActive;
  final Color? isActiveColor;
  const HealthMetrixCommonContainer({
    super.key,
    required this.image,
    required this.title,
    required this.value,
    required this.textUnit,
    required this.isActive,
    this.isActiveColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // height:100.h,
      padding: EdgeInsets.all(14.h),
      decoration: BoxDecoration(
        color: ColorUtility.color0D0D0E,
        border: Border.all(
          color: ColorUtility.colorFFFFF.withAlpha(30),
          width: 2.w,
        ),
        borderRadius: BorderRadius.circular(13.r),
        image: DecorationImage(
          image: ExactAssetImage(ImageUtility.staticsBgImg),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(height: 45.h, child: Image.asset(image)),
              SizedBox(width: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: StyleUtility.soraRegularC3C3C3TextStyle.copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        value,
                        style: StyleUtility.soraBoldFFFFFTextStyle.copyWith(
                          fontSize: 18.sp,
                        ),
                      ),
                      SizedBox(width: 7.w),
                      Text(
                        textUnit,
                        style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                          fontSize: 14.sp,
                          color: isActiveColor ?? ColorUtility.color56E3FF,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          isActive
              ? Icon(
                  Icons.arrow_forward_ios,
                  color: ColorUtility.colorFFFFF,
                  size: 16.sp,
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }
}
