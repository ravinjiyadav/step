import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/faq_model.dart';
import 'package:step_app/screens/bottomNavigation/settings/faq/faq_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

Widget faqWidget(FaqController controller) {
  return SizedBox(
    height: getHeight(0.6),
    child: Obx(() => controller.isLoading.value
        ? circleProgressIndCustom()
        : controller.faqList.isEmpty
            ? noDataFound()
            : ListView.builder(
                itemCount: controller.faqList.length,
                // physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.only(bottom: 25.h),
                itemBuilder: (context, index) {
                  FaqModel data = controller.faqList[index];
                  return Container(
                    margin: EdgeInsets.only(top: 10.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                        gradient: LinearGradient(
                            colors: ColorUtility.borderButtonColor)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4.r),
                      child: ExpansionTile(
                        // backgroundColor: ColorUtility.bgColor,
                        // collapsedBackgroundColor: ColorUtility.color0D0D0E,
                        iconColor: Colors.white,
                        collapsedIconColor: Colors.white,
                        title: Text(
                          data.question,
                          style: StyleUtility.bottomTabTextStyle.copyWith(
                              fontSize: TextSizeUtility.textSize14.sp,
                              color: ColorUtility.colorFFFFF),
                        ),
                        children: <Widget>[
                          // Divider(
                          //   color: ColorUtility.colorFBF8FF.withOpacity(0.2),
                          //   thickness: 0.7,
                          // ),
                          ListTile(
                              title: Text(
                            data.answere,
                            style: StyleUtility.bottomTabTextStyle.copyWith(
                                fontSize: TextSizeUtility.textSize12.sp,
                                // height: 1.5,
                                color: ColorUtility.colorFFFFF),
                          )),
                        ],
                      ),
                    ),
                  );
                })),
  );
}
