import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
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
      return controller.isHealthDataLoading.value == true
          ? Center(child: circleProgressIndCustom())
          : (controller.calculateHealthMetrix.value?.data?.isBlank ?? true)
          ? SizedBox(
              height: 400.h,
              child: noDataFound(text: 'Your health profile data is empty'),
            )
          : Column(
              children: [
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Routes.bmiBmrDetailScreen(1);
                        },
                        child: HealthMetrixCommonContainer(
                          image: ImageUtility.bmrIcon,
                          title:
                              controller
                                  .calculateHealthMetrix
                                  .value
                                  .data
                                  ?.bmi
                                  ?.title ??
                              '',
                          value:
                              controller
                                  .calculateHealthMetrix
                                  .value
                                  .data
                                  ?.bmi
                                  ?.value
                                  .toString() ??
                              '',
                          textUnit:
                              controller
                                  .calculateHealthMetrix
                                  .value
                                  .data
                                  ?.bmi
                                  ?.category ??
                              '',
                        ),
                      ),
                    ),
                    SizedBox(width: 20.w),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Routes.bmiBmrDetailScreen(2);
                        },
                        child: HealthMetrixCommonContainer(
                          image: ImageUtility.bmiIcon,
                          title:
                              controller
                                  .calculateHealthMetrix
                                  .value
                                  .data
                                  ?.bmr
                                  ?.title ??
                              '',
                          value:
                              controller
                                  .calculateHealthMetrix
                                  .value
                                  .data
                                  ?.bmr
                                  ?.value
                                  .toString() ??
                              '',
                          textUnit: 'Kcal/day',
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Expanded(
                      child: HealthMetrixCommonContainer(
                        image: ImageUtility.bmrIcon,
                        title:
                            controller
                                .calculateHealthMetrix
                                .value
                                .data
                                ?.tdee
                                ?.title ??
                            '',
                        value:
                            controller
                                .calculateHealthMetrix
                                .value
                                .data
                                ?.tdee
                                ?.value
                                .toString() ??
                            '',
                        textUnit: 'Kcal/day',
                      ),
                    ),
                    SizedBox(width: 20.w),
                    Expanded(
                      child: HealthMetrixCommonContainer(
                        image: ImageUtility.targetIcon,
                        title:
                            controller
                                .calculateHealthMetrix
                                .value
                                .data
                                ?.goals
                                ?.title ??
                            '',
                        value:
                            controller
                                .calculateHealthMetrix
                                .value
                                .data
                                ?.goals
                                ?.dailyCalories
                                ?.toString() ??
                            '',
                        textUnit: 'Kcal/day',
                      ),
                    ),
                  ],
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
  const HealthMetrixCommonContainer({
    super.key,
    required this.image,
    required this.title,
    required this.value,
    required this.textUnit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 42.h, child: Image.asset(image)),
          SizedBox(height: 10.h),
          Text(
            title,
            style: StyleUtility.soraRegularC3C3C3TextStyle.copyWith(
              fontSize: 16.sp,
            ),
          ),
          Text(
            value,
            style: StyleUtility.soraBoldFFFFFTextStyle.copyWith(
              fontSize: 22.sp,
            ),
          ),
          Text(
            textUnit,
            style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
              fontSize: 16.sp,
            ),
          ),
        ],
      ),
    );
  }
}
