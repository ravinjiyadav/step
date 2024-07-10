// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/help%20support/help_and_support_widgets.dart';
import 'package:step_app/screens/drawer_menu/help%20support/help_support_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class HelpAndSupportScreen extends StatefulWidget {
  const HelpAndSupportScreen({super.key});

  @override
  State<HelpAndSupportScreen> createState() => _HelpAndSupportScreenState();
}

class _HelpAndSupportScreenState extends State<HelpAndSupportScreen> {
  final HelpSupportController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
          backgroundColor: ColorUtility.bgColor,
          appBar: appbarOnlyTitleCenter("Help & Support",
              isBackBtnShow: true, centerTitle: false),
          body: SafeArea(
              child: Obx(() => Stack(
                    children: [
                      SingleChildScrollView(
                          child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 10.h),
                                    Container(
                                      alignment: Alignment.center,
                                      child: Image.asset(
                                          ImageUtility.contactImage,
                                          width: MediaQuery.of(context)
                                              .size
                                              .width),
                                    ),
                                    SizedBox(height: 24.h),
                                    Form(
                                      key: controller.contactUpformKey,
                                      child: Container(
                                        // height: 725.h,
                                        width: getWidth(),
                                        padding: EdgeInsets.only(
                                            right: 8.0, left: 8.0),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            gradient: LinearGradient(
                                                colors: ColorUtility
                                                    .borderButtonColor)),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(height: 10.h),
                                            Text("Enter Your Query",
                                                style: StyleUtility
                                                    .soraRegularWhiteTextStyle
                                                    .copyWith(
                                                  fontSize: TextSizeUtility
                                                      .textSize24.sp,
                                                )),
                                            SizedBox(height: 15.h),
                                            nameTextFieldWidget(controller),
                                            SizedBox(height: 10.h),
                                            emailTextFieldWidget(controller),
                                            SizedBox(height: 15.h),
                                            phoneTextFieldWidget(controller),
                                            SizedBox(height: 15.h),
                                            subjectTextFieldWidget(controller),
                                            SizedBox(height: 15.h),
                                            deviceNameTextFieldWidget(
                                                controller),
                                            SizedBox(height: 15.h),
                                            messageBoxTextField(controller),
                                            SizedBox(height: 15.h),
                                            imageUploadHelpWidget(controller),
                                            SizedBox(height: 15.h),
                                            videoUploadHelpWidget(controller),
                                            SizedBox(height: 15.h),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 20.h),
                                    sendBtnHelp(controller)
                                  ]))),
                      controller.isLoading.value
                          ? circleProgressIndCustomDialogBehv1()
                          : Container()
                    ],
                  )))),
    );
  }
}
