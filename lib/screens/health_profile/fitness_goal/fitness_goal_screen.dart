import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/health_profile/fitness_goal/fitness_goal_controller.dart';
import 'package:step_app/screens/health_profile/health_profile_controller.dart';
import 'package:step_app/screens/health_profile/widgets/progress_bar_widget.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/custom_drop_down_field.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class FitnessGoalProfileScreen extends StatefulWidget {
  const FitnessGoalProfileScreen({super.key});

  @override
  State<FitnessGoalProfileScreen> createState() =>
      _FitnessGoalProfileScreenState();
}

class _FitnessGoalProfileScreenState extends State<FitnessGoalProfileScreen> {
  final FitnessProfileController controller = Get.find();
  final HealthProfileController healthProfileController = Get.put(
    HealthProfileController(),
  );
  @override
  void initState() {
    super.initState();
    // AppLogger.logD(
    //   "healthProfileController.selectedFeet.value${healthProfileController.selectedFeet.value ?? null}",
    // );
    // AppLogger.logD(
    //   "healthProfileController.selectedFeet.value ${healthProfileController.selectedInch.value ?? null}",
    // );
    // AppLogger.logD(
    //   "healthProfileController.gender ${healthProfileController.selectGenderType.value ?? null}",
    // );
    // AppLogger.logD(
    //   "healthProfileController.WeightUnit.value ${healthProfileController.selectWeightUnit.value ?? null}",
    // );
    // AppLogger.logD(
    //   "healthProfileController.weight.value ${healthProfileController.weightController.text ?? null}",
    // );
    controller.getFitnessGoalListApi();
    controller.getFitnessLevelListApi();
    controller.getProfessionListApi();
  }

  @override
  Widget build(BuildContext context) {
    final FitnessProfileController controller = Get.find();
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
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              child: Obx(
                () => controller.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProgressBarWidget(
                            stepIndex: 1,
                            quetionText: '2',
                            titleText: 'Your Fitness Goals',
                          ),
                          SizedBox(height: 24.h),
                          Expanded(
                            child: Column(
                              children: [
                                CustomDropDownField(
                                  labelShow: true,
                                  label: 'Profession',
                                  value: controller.selectProfessionType,
                                  onChanged: (newValue) {
                                    controller.selectProfessionType.value =
                                        newValue!;
                                    // controller.fitnessGoals.forEach((goal) {
                                    //   AppLogger.logD('Selected goal: $goal');
                                    // });
                                  },
                                  items: controller.professionList
                                      .map(
                                        (value) => DropdownMenuItem(
                                          value: value,
                                          child: Text(value.profession ?? ''),
                                        ),
                                      )
                                      .toList(),
                                ),
                                SizedBox(height: 20.h),

                                CustomDropDownField(
                                  labelShow: true,
                                  label: 'Fitness Level',
                                  value: controller.selectFitnessLevelType,
                                  onChanged: (newValue) {
                                    controller.selectFitnessLevelType.value =
                                        newValue!;
                                    // controller.fitnessGoals.forEach((goal) {
                                    //   AppLogger.logD('Selected goal: $goal');
                                    // });
                                  },
                                  items: controller.fitnessLevelList
                                      .map(
                                        (value) => DropdownMenuItem(
                                          enabled: true,

                                          value: value,
                                          child: Text(value.fitnessLevel ?? ''),
                                        ),
                                      )
                                      .toList(),
                                ),
                                SizedBox(height: 20.h),

                                CustomDropDownField(
                                  labelShow: true,
                                  label: 'Fitness Goal',
                                  value: controller.selectFitnessGoalType,
                                  onChanged: (newValue) {
                                    controller.selectFitnessGoalType.value =
                                        newValue!;
                                    // controller.fitnessGoals.forEach((goal) {
                                    //   AppLogger.logD('Selected goal: $goal');
                                    // });
                                  },
                                  items: controller.fitnessGoalList
                                      .map(
                                        (value) => DropdownMenuItem(
                                          value: value,
                                          child: Text(value.goal ?? ''),
                                        ),
                                      )
                                      .toList(),
                                ),
                                Spacer(),
                                CustomButton(
                                  buttonText: "Submit",
                                  height: 44.h,
                                  onTap: () async {
                                    await controller.sendAllData();
                                    // Routes.bottomBarScreen();
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
