import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/health_profile/health_profile_controller.dart';
import 'package:step_app/screens/health_profile/widgets/progress_bar_widget.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/custom_drop_down_field.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class FitnessGoalHealthScreen extends StatelessWidget {
  FitnessGoalHealthScreen({super.key});
  final HealthProfileController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack("Health Profile Setup",
          isBackBtnShow: true, centerTitle: false),
      body: SafeArea(
          child: Stack(
        children: [
          FooterGifWidget(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProgressBarWidget(
                  stepIndex: 4,
                  quetionText: '5',
                  titleText: 'Fitness Goal',
                ),
                SizedBox(
                  height: 24.h,
                ),
                Text(
                  'Your Fitness Goal?',
                  style: StyleUtility.soraBoldFBF8FFTextStyle
                      .copyWith(fontSize: 16.sp),
                ),
                SizedBox(
                  height: 10.h,
                ),

                // DropdownButtonFormField<String>(
                //   value: controller.selectedGoal?.value,
                //   icon: const Icon(Icons.keyboard_arrow_down,
                //       color: Colors.white),
                //   decoration: InputDecoration(
                //     filled: true,
                //     fillColor: Colors.black.withValues(alpha: 0.6),
                //     contentPadding:
                //         EdgeInsets.symmetric(horizontal: 16, vertical: 16.h),
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(12),
                //       borderSide: BorderSide(color: ColorUtility.colorEEEEEE),
                //     ),
                //     enabledBorder: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(12),
                //       borderSide: const BorderSide(color: ColorUtility.colorEEEEEE),
                //     ),
                //     focusedBorder: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(12),
                //       borderSide: const BorderSide(color: ColorUtility.colorEEEEEE),
                //     ),
                //   ),
                //   dropdownColor: ColorUtility.color171717,
                //   style: const TextStyle(color: Colors.white),
                //   hint: const Text("Select One",
                //       style: TextStyle(color: Colors.white70)),
                //   onChanged: (String? newValue) {
                //     controller.selectedGoal?.value = newValue.toString();
                //   },
                //   items: controller.fitnessGoals.map((goal) {
                //     return DropdownMenuItem<String>(
                //       value: goal,
                //       child: Column(
                //         children: [
                //           Align(
                //             alignment: Alignment.centerLeft,
                //             child: Text(goal,style: StyleUtility.soraNormalFFFFFTextStyle,),
                //           ),
                //           SizedBox(height: 3.h,),
                //           if (goal != controller.fitnessGoals.last)
                //           Divider(color: Colors.grey.shade700, height: 1),
                //         ],
                //       ),
                //     );
                //   }).toList(),
                // ),

                CustomDropDownField(
                    value: controller.selectedGoal,
                    onChanged: (String? newValue) {
                      controller.selectedGoal.value = newValue!;
                      controller.fitnessGoals.forEach((goal) {
                        AppLogger.logD('Selected goal: $goal');
                      });
                    },
                    items: controller.fitnessGoals),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: CustomButton(
                        buttonText: 'Skip',
                        borderRadius: 12.0.r,
                        buttonType: ButtonType.borderType,
                        onTap: () {},
                        height: 40.h,
                      ),
                    ),
                    SizedBox(
                      width: 20.w,
                    ),
                    Expanded(
                      child: CustomButton(
                        buttonText: 'Next',
                        borderRadius: 12.0.r,
                        onTap: () {
                          Routes.fitnessLevelHealthProfileScreen();
                        },
                        height: 40.h,
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      )),
    );
  }
}
