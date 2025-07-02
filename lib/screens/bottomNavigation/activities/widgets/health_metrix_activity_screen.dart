import 'package:flutter/gestures.dart';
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
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 160.h),
              RichText(
                text: TextSpan(
                  text:
                      'Activate your Health Matrix for personalized insights.',
                  style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                    fontSize: 14.sp,
                  ),
                  children: [
                    TextSpan(
                      text: ' Click here ',
                      style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                        fontSize: 16.sp,
                        color: ColorUtility.color19C5DC,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Routes.updateHealthProfileScreen();
                        },
                    ),
                    TextSpan(
                      text: 'to update your health profile now!',
                      style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }

      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 30.h),
          InkWell(
            onTap: () {
              Routes.bmiDetailScreen(1);
            },
            child: HealthMetrixCommonContainer(
              image: ImageUtility.bmiIcon,
              title: data.bmi?.title ?? '',
              value: data.bmi?.value.toString() ?? '',
              textUnit: data.bmi?.category ?? '',
              isActive: true,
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
  const HealthMetrixCommonContainer({
    super.key,
    required this.image,
    required this.title,
    required this.value,
    required this.textUnit,
    required this.isActive,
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
                          color: ColorUtility.color56E3FF,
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
