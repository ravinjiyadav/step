import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi__bmr_detail/widgets/bmi_info_widget.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi__bmr_detail/widgets/speedometer_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class BMIBMRDetailScreen extends StatefulWidget {
  const BMIBMRDetailScreen({super.key});

  @override
  State<BMIBMRDetailScreen> createState() => _BMIBMRDetailScreenState();
}

class _BMIBMRDetailScreenState extends State<BMIBMRDetailScreen> {
  final ActivitiesController controller = Get.find();
  @override
  void initState() {
    if (Get.arguments != null && Get.arguments?["id"] != null) {
      int id = Get.arguments?["id"];
      controller.id.value = id;
      AppLogger.logD('HealthMetrixID ${controller.id}');
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: appbarOnlyTitleCenter(
          controller.id.value == 1 ? 'BMI' : 'BMR',
          centerTitle: false,
          isBackBtnShow: true,
        ),
        body: Stack(
          children: [
            FooterGifWidget(),
            Column(
              children: [
                controller.id.value == 1
                    ? SpeedometerWidget(
                        bmiValue:
                            controller
                                .calculateHealthMetrix
                                .value
                                .data
                                ?.bmi
                                ?.value ??
                            0.0,
                      )
                    : Container(),
                Container(
                  margin: EdgeInsets.all(16.w),
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 20.h,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: ColorUtility.color1A1A1A),
                    color: ColorUtility.color090909,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                  height: 35.h,
                                  child: Image.asset(
                                    controller.id.value == 1
                                        ? ImageUtility.bmiIcon
                                        : ImageUtility.bmrIcon,
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Text(
                                  controller.id.value == 1
                                      ? controller
                                                .calculateHealthMetrix
                                                .value
                                                .data
                                                ?.bmi
                                                ?.value
                                                .toString() ??
                                            ''
                                      : controller
                                                .calculateHealthMetrix
                                                .value
                                                .data
                                                ?.bmr
                                                ?.value
                                                .toString() ??
                                            '',
                                  style: StyleUtility.soraBoldFFFFFTextStyle
                                      .copyWith(fontSize: 22.sp),
                                ),
                                SizedBox(width: 10.w),
                                Text(
                                  controller.id.value == 1 ? 'BMI' : 'BMR',
                                  style: StyleUtility.soraRegularC3C3C3TextStyle
                                      .copyWith(fontSize: 16.sp),
                                ),
                              ],
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              controller.id.value == 1
                                  ? controller
                                            .calculateHealthMetrix
                                            .value
                                            .data
                                            ?.bmi
                                            ?.description
                                            .toString() ??
                                        ''
                                  : controller
                                            .calculateHealthMetrix
                                            .value
                                            .data
                                            ?.bmr
                                            ?.description
                                            .toString() ??
                                        '',
                              style: StyleUtility.soraRegular7D7D7DTextStyle
                                  .copyWith(fontSize: 16.sp),
                            ),
                          ],
                        ),
                      ),
                      controller.id.value == 1
                          ? Container(
                              padding: EdgeInsets.all(14.w),
                              decoration: BoxDecoration(
                                color: ColorUtility.color001A09,
                              ),
                              child: Text(
                                controller
                                        .calculateHealthMetrix
                                        .value
                                        .data
                                        ?.bmi
                                        ?.category
                                        .toString() ??
                                    '',
                                style: StyleUtility.soraRegularFFFFFTextStyle
                                    .copyWith(color: ColorUtility.color00FF26),
                              ),
                            )
                          : Container(),
                    ],
                  ),
                ),
                SizedBox(height: 22.h),
                BmiInfoWidget(controller: controller),
              ],
            ),
          ],
        ),
      );
    });
  }
}
