//********************************************************   Modification Phase 3 In Activity Screen *********************************************************************/

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/widgets/health_metrix_activity_screen.dart';
import 'package:step_app/screens/bottomNavigation/activities/widgets/step_activity_widget.dart';
import 'package:step_app/screens/bottomNavigation/common_header/common_menu_header.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  final ActivitiesController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CommonMenuHeader(),
              ),
              Expanded(
                child: Stack(
                  children: [
                    FooterGifWidget(),
                    SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Your Activity",
                              style: StyleUtility.ts24white600SoroFBF8FF
                                  .copyWith(
                                    fontSize: TextSizeUtility.textSize18.sp,
                                  ),
                            ),
                            SizedBox(height: 12.h),
                            Obx(
                              () => Row(
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () async {
                                        await controller.onClickActivityTab(
                                          ActivityStepAndHealthTab.step,
                                        );
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(8.w),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12.0,
                                          ),
                                          gradient:
                                              controller
                                                      .tabActivitySelected
                                                      .value ==
                                                  ActivityStepAndHealthTab.step
                                              ? pinkGradient
                                              : disableGradient,
                                        ),
                                        child: Obx(() {
                                          return Text(
                                            "Step",
                                            style: StyleUtility
                                                .soraRegularWhiteTextStyle
                                                .copyWith(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                      controller
                                                              .tabActivitySelected
                                                              .value ==
                                                          ActivityStepAndHealthTab
                                                              .step
                                                      ? ColorUtility.whiteColor
                                                      : ColorUtility
                                                            .colorDBDBDB,
                                                ),
                                          );
                                        }),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () async {
                                        await controller.onClickActivityTab(
                                          ActivityStepAndHealthTab.healthMatrix,
                                        );
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(8.w),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12.0,
                                          ),
                                          gradient:
                                              controller
                                                      .tabActivitySelected
                                                      .value ==
                                                  ActivityStepAndHealthTab
                                                      .healthMatrix
                                              ? pinkGradient
                                              : disableGradient,
                                        ),
                                        child: Text(
                                          "Health Metrix",
                                          style: StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600,
                                                color:
                                                    controller
                                                            .tabActivitySelected
                                                            .value ==
                                                        ActivityStepAndHealthTab
                                                            .healthMatrix
                                                    ? ColorUtility.whiteColor
                                                    : ColorUtility.colorDBDBDB,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10.h),
                            controller.tabActivitySelected.value ==
                                    ActivityStepAndHealthTab.step
                                ? StepActivityWidget(controller: controller)
                                : HealthMetrixActivityScreen(
                                    controller: controller,
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ActivityDataWidget extends StatelessWidget {
  final String title;
  final String image;
  final String subTitle;
  final bool? boldText;

  const ActivityDataWidget({
    super.key,
    required this.title,
    required this.image,
    required this.subTitle,
    this.boldText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SizedBox(height: 24.h, width: 24.w, child: Image.asset(image)),
            SizedBox(width: 8.w),
            Text(
              // "Avg Daily Distance",
              title,
              style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
        Text(
          // "${controller.activityWeekMonthModel.value.distanceAvrage} KM",
          subTitle,
          style: StyleUtility.soraRegularE8E8E8TextStyle.copyWith(
            fontSize: boldText == true ? 18.sp : 14.sp,
            fontWeight: boldText == true ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
