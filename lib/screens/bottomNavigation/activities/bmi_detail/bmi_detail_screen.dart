import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi_detail/widgets/bmi_info_widget.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi_detail/widgets/speedometer_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class BMIDetailScreen extends StatefulWidget {
  const BMIDetailScreen({super.key});

  @override
  State<BMIDetailScreen> createState() => _BMIDetailScreenState();
}

class _BMIDetailScreenState extends State<BMIDetailScreen> {
  final ActivitiesController controller = Get.find();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: appbarOnlyTitleCenter(
          'BMI',
          centerTitle: false,
          isBackBtnShow: true,
        ),
        body: Stack(
          children: [
            FooterGifWidget(),
            SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  SpeedometerWidget(
                    bmiValue:
                        controller
                            .calculateHealthMetrix
                            .value
                            .data
                            ?.bmi
                            ?.value ??
                        0.0,
                  ),
                  SizedBox(height: 16.h),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: ColorUtility.color1A1A1A),
                      color: ColorUtility.color090909,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                  height: 35.h,
                                  child: Image.asset(ImageUtility.bmiIcon),
                                ),
                                SizedBox(width: 5.w),
                                Text(
                                  'BMI = ${controller.calculateHealthMetrix.value.data?.bmi?.value.toString() ?? ''} kg/m²',
                                  style: StyleUtility
                                      .soraSemiBold56E3FFTextStyle
                                      .copyWith(fontSize: 16.sp),
                                ),
                              ],
                            ),
                            Container(
                              padding: EdgeInsets.all(10.w),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6.r),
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
                                    .copyWith(
                                      color:
                                          (controller
                                                  .calculateHealthMetrix
                                                  .value
                                                  .data
                                                  ?.bmi
                                                  ?.category ==
                                              'Underweight')
                                          ? ColorUtility.colorFCE400
                                          : (controller
                                                    .calculateHealthMetrix
                                                    .value
                                                    .data
                                                    ?.bmi
                                                    ?.category ==
                                                'Normal')
                                          ? ColorUtility.color1C8137
                                          : (controller
                                                        .calculateHealthMetrix
                                                        .value
                                                        .data
                                                        ?.bmi
                                                        ?.category ??
                                                    '') ==
                                                'Overweight'
                                          ? Colors.orangeAccent
                                          : ColorUtility.colorBC2020,
                                      //  ColorUtility.color00FF26
                                    ),
                              
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 5.h),
                        Text(
                          controller
                                  .calculateHealthMetrix
                                  .value
                                  .data
                                  ?.bmi
                                  ?.recommendation
                                  .toString() ??
                              '',
                          style: StyleUtility.soraRegular7D7D7DTextStyle
                              .copyWith(fontSize: 14.sp),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15.h),
                  BmiInfoWidget(controller: controller),
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
