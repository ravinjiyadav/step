// ignore_for_file: avoid_print

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:step_app/screens/bottomNavigation/settings/edit_profile/edit_profile_controller.dart';
import 'package:step_app/screens/bottomNavigation/settings/edit_profile/edit_profile_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final EditProfileController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.bgColor,
        // backgroundColor: ColorUtility.colorFFFFF,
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
                                  firstNameTextFieldEditProfile(controller),
                                  lastNameTextFieldEditProfile(controller),
                                  emailTextFieldEditProfile(controller),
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
                        ])))));
  }
}
