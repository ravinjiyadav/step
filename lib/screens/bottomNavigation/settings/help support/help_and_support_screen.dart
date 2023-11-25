// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/help%20support/help_support_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class HelpAndSupportScreen extends StatefulWidget {
  const HelpAndSupportScreen({super.key});

  @override
  State<HelpAndSupportScreen> createState() => _HelpAndSupportScreenState();
}

class _HelpAndSupportScreenState extends State<HelpAndSupportScreen> {
  final HelpSupportController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.bgColor,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: ColorUtility.whiteColor),
          elevation: 0,
          backgroundColor: ColorUtility.bgColor,
          centerTitle: false,
          title: Text(
            'Contact Us',
            style: StyleUtility.headerTextStyle
                .copyWith(fontSize: TextSizeUtility.textSize16.sp),
          ),
        ),
        body: SafeArea(
            child: Obx(() => controller.isLoading.value
                ? circleProgressIndCustom()
                : SingleChildScrollView(
                    child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 10.h,
                              ),
                              Container(
                                alignment: Alignment.center,
                                child: Image.asset(ImageUtility.contactImage,
                                    width: MediaQuery.of(context).size.width),
                              ),
                              SizedBox(
                                height: 24.h,
                              ),
                              Form(
                                key: controller.contactUpformKey,
                                child: Container(
                                  height: 560.h,
                                  // width: 999.w,
                                  padding:
                                      EdgeInsets.only(right: 8.0, left: 8.0),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8.0),
                                      gradient: LinearGradient(
                                          colors:
                                              ColorUtility.borderButtonColor)),
                                  child: Column(
                                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Quick Contact",
                                          style: StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                            fontSize:
                                                TextSizeUtility.textSize24.sp,
                                          )),
                                      SizedBox(
                                        height: 15.h,
                                      ),
                                      SimpleTextField(
                                        inputTextHeader: "Name",
                                        star: true,
                                        validators: validateName,
                                        controller: controller.nameController,
                                        hintText: "Enter your full name",
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      SimpleTextField(
                                          inputTextHeader: "Email",
                                          validators: validateEmail,
                                          star: true,
                                          controller:
                                              controller.emailController,
                                          hintText: "Enter email address"),
                                      SizedBox(
                                        height: 15.h,
                                      ),
                                      SimpleTextField(
                                          inputTextHeader: "Phone",
                                          validators: validateMobile,
                                          star: true,
                                          controller:
                                              controller.phoneController,
                                          hintText: "Enter Phone"),
                                      SizedBox(
                                        height: 15.h,
                                      ),
                                      SimpleTextField(
                                          inputTextHeader: "Subject",
                                          star: true,
                                          validators: validaterequired,
                                          controller:
                                              controller.subjectController,
                                          hintText: "Enter subject"),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      Expanded(
                                        child: SizedBox(
                                            height: 150.h,
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Message",
                                                      style: StyleUtility
                                                          .soraRegularWhiteTextStyle
                                                          .copyWith(
                                                              fontSize:
                                                                  TextSizeUtility
                                                                      .textSize16
                                                                      .sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    ),
                                                    Text("*",
                                                        style: StyleUtility
                                                            .soraRegularWhiteTextStyle
                                                            .copyWith(
                                                          fontSize:
                                                              TextSizeUtility
                                                                  .textSize16
                                                                  .sp,
                                                          color: ColorUtility
                                                              .colorFC2E2E,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ))
                                                  ],
                                                ),
                                                TextFormField(
                                                  controller: controller
                                                      .messageController,
                                                  textAlign: TextAlign.start,
                                                  maxLines: 6,
                                                  style: StyleUtility
                                                      .inputTextStyle,
                                                  textAlignVertical:
                                                      TextAlignVertical.center,
                                                  validator: validaterequired,
                                                  decoration: InputDecoration(
                                                    fillColor:
                                                        Colors.transparent,
                                                    hintStyle: StyleUtility
                                                        .hintTextStyle,
                                                    hintText: "Enter Message",
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.r),
                                                      borderSide: BorderSide(
                                                          color: ColorUtility
                                                              .colorFBF8FF
                                                              .withOpacity(
                                                                  0.30),
                                                          width: 1),
                                                    ),
                                                    disabledBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.r),
                                                      borderSide: BorderSide(
                                                          color: ColorUtility
                                                              .colorFBF8FF
                                                              .withOpacity(
                                                                  0.30),
                                                          width: 1),
                                                    ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.r),
                                                      borderSide: BorderSide(
                                                          color: ColorUtility
                                                              .colorFBF8FF
                                                              .withOpacity(
                                                                  0.30),
                                                          width: 1),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.r),
                                                      borderSide: BorderSide(
                                                          color: ColorUtility
                                                              .colorFBF8FF
                                                              .withOpacity(
                                                                  0.30),
                                                          width: 1),
                                                    ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.r),
                                                      borderSide: BorderSide(
                                                          color: ColorUtility
                                                              .colorFBF8FF
                                                              .withOpacity(
                                                                  0.30),
                                                          width: 1),
                                                    ),
                                                    errorBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.r),
                                                      borderSide: BorderSide(
                                                        color: ColorUtility
                                                            .color999999,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 24.h,
                              ),
                              CustomButton(
                                buttonText: "Send",
                                onTap: () {
                                  controller.sendBtnClick();
                                },
                              ),
                            ]))))));
  }
}
