import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/state_manager.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class PersonalAndFitnessInfo extends StatelessWidget {
  final EditProfileController controller;
  PersonalAndFitnessInfo({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Divider(color: Colors.grey.shade300, thickness: 1.0),
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    controller.isSelected.value = 0;
                  },
                  child: UserHealthProfileHeaderComon(
                    imagePath: ImageUtility.personalProfileIcon,
                    title: "Personal Info",
                    isSelected: controller.isSelected.value == 0,
                  ),
                ),
                SizedBox(width: 10.w),
                GestureDetector(
                  onTap: () {
                    controller.isSelected.value = 1;
                    Routes.updateHealthProfileScreen();
                    controller.isSelected.value = 0;
                  },
                  child: UserHealthProfileHeaderComon(
                    imagePath: ImageUtility.fitnessInfoIcon,
                    title: "Fitness Info",
                    isSelected: controller.isSelected.value == 1,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Divider(color: Colors.grey.shade300, thickness: 1.0),
          ],
        ),
      ),
    );
  }
}

class UserHealthProfileHeaderComon extends StatelessWidget {
  final String imagePath;
  final String title;
  final bool isSelected; // NEW

  const UserHealthProfileHeaderComon({
    super.key,
    required this.imagePath,
    required this.title,
    this.isSelected = false, // default to false
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorUtility.color0D0D0E,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: isSelected
              ? ColorUtility.colorFFFFF
              : ColorUtility.color4B4B4B, // Change border if selected
          width: isSelected ? 2 : 1,
        ),
        image: DecorationImage(
          image: AssetImage(ImageUtility.profileInfoBgImage),
          fit: BoxFit.cover,
        ),
      ),
      height: 106.h,
      width: 163.w,
      child: Column(
        children: [
          SizedBox(height: 16.h),
          SizedBox(width: 42.w, child: Image.asset(imagePath)),
          SizedBox(height: 12.h),
          Text(
            title,
            style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }
}