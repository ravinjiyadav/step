// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final EditProfileController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
          backgroundColor: ColorUtility.bgColor,
          appBar: appbarOnlyTitleCenter("Edit Profile",
              centerTitle: false, isBackBtnShow: true),
          body: SafeArea(
              child: SingleChildScrollView(
                  child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            profileContainer(controller),
                            sizedboxheight(16),
                            Form(
                              key: controller.profileformKey,
                              child: Container(
                                width: getWidth(),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16.w, vertical: 16.h),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16.r),
                                    image: decorationAssetImage(
                                        ImageUtility.signupBg)),
                                child: Column(
                                  children: [
                                    sizedboxheight(5),
                                    firstNameTextFieldEditProfile(controller),
                                    sizedboxheight(10),
                                    lastNameTextFieldEditProfile(controller),
                                    sizedboxheight(10),
                                    emailTextFieldEditProfile(controller),
                                    sizedboxheight(10),
                                    Obx(() => noteTextWidget(
                                        'Note',
                                        controller.userProfileData.value
                                                .editEmailEnable
                                            ? 'You have one chance to change or correct your email id.'
                                            : "You Can not change your email id.")),
                                    sizedboxheight(10),
                                    bioTextFieldEditProfile(controller),
                                  ],
                                ),
                              ),
                            ),
                            sizedboxheight(16),
                            CustomButton(
                              buttonText: "Update",
                              onTap: () {
                                controller.updateBtnClick();
                              },
                            ),
                            sizedboxheight(16),
                          ]))))),
    );
  }
}
