import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/dropdown_model.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/health_profile/health_profile_controller.dart';
import 'package:step_app/screens/health_profile/widgets/progress_bar_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/textfield/textfield.dart';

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
                InkWell(
                  onTap: () {
                    print("Tapped");
                    // showModalBottomSheetAge(controller, Get.context!);
                  },
                  child: Text(
                    'Your Fitness Goal?',
                    style: StyleUtility.soraBoldFBF8FFTextStyle
                        .copyWith(fontSize: 16.sp),
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),

                Container(
                  padding: EdgeInsets.all(16),
                  margin: EdgeInsets.only(bottom: 20.h),
                  child: DropdownButtonFormField<String>(
                    value: controller.selectedGoal?.value,
                    icon: const Icon(Icons.keyboard_arrow_down,
                        color: Colors.white),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.black.withOpacity(0.6),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                    ),
                    dropdownColor: ColorUtility.color171717,
                    style: const TextStyle(color: Colors.white),
                    hint: const Text("Select One",
                        style: TextStyle(color: Colors.white70)),
                    onChanged: (String? newValue) {
                      controller.selectedGoal?.value = newValue.toString();
                    },
                    items: controller.fitnessGoals.map((goal) {
                      return DropdownMenuItem<String>(
                        value: goal,
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Text(goal),
                              ),
                            ),
                            // if (goal != controller.fitnessGoals.last)
                            Divider(color: Colors.grey.shade700, height: 1),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // DropdownButtonFormField(
                //     decoration: InputDecoration(
                //       labelStyle: StyleUtility.hintTextStyle.copyWith(
                //         fontSize: TextSizeUtility.textSize14.sp,
                //         color: Colors.white,
                //       ),
                //       enabledBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(12.r),
                //         borderSide: BorderSide(
                //           color: ColorUtility.colorEEEEEE,
                //           width: 1.5,
                //         ),
                //       ),
                //       focusedBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(12.r),
                //         borderSide: BorderSide(
                //           color: ColorUtility.colorEEEEEE,
                //           width: 1.5,
                //         ),
                //       ),
                //       filled: true,
                //       fillColor: Colors.transparent,
                //       contentPadding: EdgeInsets.symmetric(
                //           horizontal: 16.w, vertical: 12.h),
                //     ),
                //     isExpanded: true,
                //     icon: Icon(
                //       Icons.keyboard_arrow_down_outlined,
                //       color: Colors.white,
                //     ),
                //     hint: Text(
                //       "Select One",
                //       style: StyleUtility.hintTextStyle,
                //     ),

                //     // value: controller.selectTicketType.value.name.isNotEmpty
                //     //     ? controller.selectTicketType.value
                //     //     : null,
                //     // items: controller.ticketTypeList
                //     //     .map((DropdownModel dropdownModel) {
                //     //   return DropdownMenuItem<DropdownModel>(
                //     //     value: dropdownModel,
                //     //     child: Text(
                //     //       dropdownModel.name,
                //     //       style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                //     //         fontSize: TextSizeUtility.textSize14.sp,
                //     //         fontWeight: FontWeight.w400,
                //     //       ),
                //     //     ),
                //     //   );
                //     // }).toList(),
                //     // onChanged: (DropdownModel? selectedModel) {
                //     //   if (selectedModel == null) return;
                //     //   controller.selectTicketType.value = selectedModel;

                //     //   AppLogger.logD('Selected value: ${selectedModel.name}');
                //     //   AppLogger.logD('Selected ID: ${selectedModel.value}');
                //     // },
                //     dropdownColor: ColorUtility.color171717,
                //     value: controller.selectedGoal.value,
                //     elevation: 16,
                //     style: const TextStyle(color: Colors.deepPurple),

                //     // Array list of items
                //     items: controller.items.map((String items) {
                //       return DropdownMenuItem(
                //         value: items,
                //         child: Text(
                //           items,
                //           style:
                //               StyleUtility.soraRegularWhiteTextStyle.copyWith(
                //             fontSize: TextSizeUtility.textSize14.sp,
                //             fontWeight: FontWeight.w400,
                //           ),
                //         ),
                //       );
                //     }).toList(),
                //     // After selecting the desired option,it will
                //     // change button value to selected value
                //     onChanged: (String? newValue) {
                //       controller.selectedGoal.value = newValue!;
                //     }),

                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: CustomButton(
                        buttonText: 'Skip',
                        borderRadius: 12.0.r,
                        buttonType: ButtonType.borderType,
                        fontsize: 16.sp,
                        textStyle: StyleUtility.soraRegularDBDBDBTextStyle,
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
                        fontsize: 16.sp,
                        textStyle: StyleUtility.soraRegularDBDBDBTextStyle,
                        onTap: () {
                          Routes.fitnessGoalHealthProfileScreen();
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
