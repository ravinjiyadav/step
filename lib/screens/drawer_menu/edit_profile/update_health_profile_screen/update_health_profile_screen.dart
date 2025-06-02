import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/custom_drop_down_field.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';
import 'update_health_profile_controller.dart';

class UpdateHealthProfileScreen extends StatelessWidget {
  UpdateHealthProfileScreen({super.key});

  final UpdateHealthProfileController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack(
        "Health Profile Setup",
        isBackBtnShow: true,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            FooterGifWidget(),
            Padding(
              padding: EdgeInsets.all(16.sp),
              child: Column(
                children: [
                  // CustomDropDownField(
                  //   labelShow: true,
                  //   label: 'Gender',
                  //   value: controller.dropdownGender,
                  //   onChanged: (String? newValue) {
                  //     controller.dropdownGender.value = newValue!;
                  //     // controller.fitnessGoals.forEach((goal) {
                  //     //   AppLogger.logD('Selected goal: $goal');
                  //     // });
                  //   },
                  //   items: controller.genderList
                  //       .map((String value) => DropdownMenuItem<String>(
                  //             value: value,
                  //             child: Text(value),
                  //           ))
                  //       .toList(),
                  // ),
                
                
                  SizedBox(height: 20.h),
                  BlacktextField(
                    title: "Date of Birth",
                    // controller: controller.emailController,
                    hintText: AppStrings.hintEnterYourEmailAddress,
                    validators: validateEmail,
                  ),
                  SizedBox(height: 20.h),
                  BlacktextField(
                    title: "Weight (In Kg )",
                    // controller: controller.emailController,
                    hintText: AppStrings.hintEnterYourEmailAddress,
                    validators: validateEmail,
                  ),
                  SizedBox(height: 20.h),
                  BlacktextField(
                    title: "Height ( In KG )",
                    // controller: controller.emailController,
                    hintText: AppStrings.hintEnterYourEmailAddress,
                    validators: validateEmail,
                  ),
                  SizedBox(height: 20.h),
                  // CustomDropDownField(
                  //   labelShow: true,
                  //   label: 'Fitness Goal',
                  //   value: controller.dropdownGender,
                  //   onChanged: (String? newValue) {
                  //     controller.dropdownGender.value = newValue!;
                  //     // controller.fitnessGoals.forEach((goal) {
                  //     //   AppLogger.logD('Selected goal: $goal');
                  //     // });
                  //   },
                  //   items: controller.genderList
                  //       .map((String value) => DropdownMenuItem<String>(
                  //             value: value,
                  //             child: Text(value),
                  //           ))
                  //       .toList(),
                  // ),
                  SizedBox(height: 20.h),
                  // CustomDropDownField(
                  //   labelShow: true,
                  //   label: 'Profession',
                  //   value: controller.dropdownGender,
                  //   onChanged: (String? newValue) {
                  //     controller.dropdownGender.value = newValue!;
                  //     // controller.fitnessGoals.forEach((goal) {
                  //     //   AppLogger.logD('Selected goal: $goal');
                  //     // });
                  //   },
                  //   items: controller.genderList
                  //       .map((String value) => DropdownMenuItem<String>(
                  //             value: value,
                  //             child: Text(value),
                  //           ))
                  //       .toList(),
                  // ),
                  SizedBox(height: 20.h),
                  // CustomDropDownField(
                  //   labelShow: true,
                  //   label: 'Fitness level',
                  //   value: controller.dropdownGender,
                  //   onChanged: (String? newValue) {
                  //     controller.dropdownGender.value = newValue!;
                  //     // controller.fitnessGoals.forEach((goal) {
                  //     //   AppLogger.logD('Selected goal: $goal');
                  //     // });
                  //   },
                  //   items: controller.genderList
                  //       .map((String value) => DropdownMenuItem<String>(
                  //             value: value,
                  //             child: Text(value),
                  //           ))
                  //       .toList(),
                  // ),
                 
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
