import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/health_profile/health_profile_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class GenderSelectionWidget extends StatelessWidget {
  final HealthProfileController controller;
  final int index;
  final String image;
  final String genderText;

  GenderSelectionWidget({
    super.key,
    required this.controller,
    required this.image,
    required this.genderText,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      bool isSelected = controller.selectIndex.value == index;
      return InkWell(
        onTap: () {
          controller.selectIndex.value = index;
          AppLogger.logD("controller.selectIndex.value $index");
        },
        child: Column(
          children: [
            SizedBox(
              height: 16.h,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 24.w, height: 24.h, child: Image.asset(image)),
                SizedBox(
                  width: 10.w,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              genderText,
                              style: StyleUtility.soraRegularE8E8E8TextStyle
                                  .copyWith(fontSize: 14.sp),
                            ),
                            Container(
                                height: 20.h,
                                width: 20.w,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: isSelected == false
                                      ? Border.all(
                                          color: ColorUtility.colorE8E8E8,
                                          width: 1,
                                        )
                                      : null,
                                  color: isSelected
                                      ? ColorUtility.color4CAF50
                                      : Colors.transparent,
                                ),
                                child: isSelected
                                    ? Icon(
                                        Icons.check,
                                        size: 14.sp,
                                        color: ColorUtility.color000000,
                                      )
                                    : null)
                          ]),
                      SizedBox(
                        height: 10.h,
                      ),
                      index == 3
                          ? Container()
                          : Divider(
                              color: ColorUtility.colorFFFFF
                                  .withValues(alpha: 0.2),
                            )
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      );
    });
  }
}
