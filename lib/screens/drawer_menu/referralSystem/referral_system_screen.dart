// ignore_for_file: prefer_const_constructors, avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/referralSystem/referral_system_controller.dart';
import 'package:step_app/screens/drawer_menu/referralSystem/referral_system_widget.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';

class ReferralSystemScreen extends StatelessWidget {
  ReferralSystemScreen({Key? key}) : super(key: key);
  final ReferralSystemController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.bgColor,
        appBar: appbarOnlyTitleCenter('Referral Reward',
            isBackBtnShow: true, centerTitle: false),
        body: SafeArea(
            child: SingleChildScrollView(
                child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Obx(() => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedboxheight(10),
                              Container(
                                alignment: Alignment.center,
                                child: Image.asset(
                                    ImageUtility.referralSystemImage,
                                    width: MediaQuery.of(context).size.width),
                              ),
                              sizedboxheight(15),
                              Column(
                                children: [
                                  rowGradientContainer("1",
                                      "Refer your friends to join Stepmint."),
                                  SizedBox(
                                    height: 8.h,
                                  ),
                                  rowGradientContainer("2",
                                      "Guide them to purchase any suitable package."),
                                  SizedBox(
                                    height: 8.h,
                                  ),
                                  rowGradientContainer("3",
                                      "Earn rewards for your successful referrals.")
                                ],
                              ),
                              sizedboxheight(24),
                              referralLinkWidget(controller),

                              sizedboxheight(24),
                              referralCodeWidget(controller),

                              sizedboxheight(24),
                              CustomButton(
                                buttonText: AppStrings.buttonReferNow,
                                onTap: () {
                                  controller.shareBtnClick();
                                },
                              ),
                              sizedboxheight(24),
                              detailsContainerReferral(controller),
                              sizedboxheight(35),
                              tabRowReferral(controller),
                              sizedboxheight(10),
                              if (controller.tabSelectedIndex.value == 0) ...{
                                controller.isLoading.value
                                    ? circleProgressIndCustom(topPadding: 20.h)
                                    : controller.referralHistoryList.isEmpty
                                        ? noDataFound(topPadding: 20.h)
                                        : tabViewReferralHistoryWidget(
                                            controller.referralHistoryList),
                              } else if (controller.tabSelectedIndex.value ==
                                  1) ...{
                                controller.isLoading.value
                                    ? circleProgressIndCustom(topPadding: 30.h)
                                    : controller.referralUserList.isEmpty
                                        ? noDataFound(topPadding: 20.h)
                                        : tabViewReferralUserWidget(
                                            controller.referralUserList),
                              },
                              sizedboxheight(30.h)
                            ]))))));
  }
}
