import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi__bmr_detail/widgets/bmr_info_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class BmrDetailScreen extends StatelessWidget {
  const BmrDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ActivitiesController controller = Get.find();
    return Obx(() {
      return Scaffold(
        appBar: appbarOnlyTitleCenter(
          'BMR',
          centerTitle: false,
          isBackBtnShow: true,
        ),
        body: Stack(
          children: [
            FooterGifWidget(),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    SizedBox(
                      child: Image.asset(
                        ImageUtility.bmrHeaderImage,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Container(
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
                                      child: Image.asset(ImageUtility.bmrIcon),
                                    ),
                                    SizedBox(width: 10.w),

                                    Text(
                                      'BMR = ${controller.calculateHealthMetrix.value.data?.bmr?.value.toString() ?? ''} Calories/day',
                                      style: StyleUtility
                                          .soraSemiBold56E3FFTextStyle
                                          .copyWith(fontSize: 16.sp),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10.h),
                    BmrInfoWidget(controller: controller),
                    SizedBox(height: 100.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
