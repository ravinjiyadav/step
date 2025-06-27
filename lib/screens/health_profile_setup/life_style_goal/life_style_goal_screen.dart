import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/health_profile_setup/life_style_goal/life_style_goal_controller.dart';
import 'package:step_app/screens/health_profile_setup/user_health_profile_info/user_health_profile_info_controller.dart';
import 'package:step_app/screens/health_profile_setup/widgets/progress_bar_widget.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/widgets/pop_up/show_pop_for_gender.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/custom_drop_down_field.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';

class LifestyleGoalsScreenScreen extends StatefulWidget {
  const LifestyleGoalsScreenScreen({super.key});

  @override
  State<LifestyleGoalsScreenScreen> createState() =>
      _LifestyleGoalsScreenScreenState();
}

class _LifestyleGoalsScreenScreenState
    extends State<LifestyleGoalsScreenScreen> {
  final LifeStyleGoalController controller = Get.find();
  final UserHealthProfileInfoController healthProfileController = Get.put(
    UserHealthProfileInfoController(),
  );
  @override
  void initState() {
    super.initState();
    controller.getFitnessGoalListApi();
    controller.getFitnessLevelListApi();
    controller.getProfessionListApi();
  }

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
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              child: Obx(
                () => controller.isLoading.value
                    ? circleProgressIndCustom()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProgressBarWidget(
                            stepIndex: 1,
                            quetionText: '2',
                            titleText: 'Your Lifestyle & Goals',
                            subText:
                                'Tell us how you live and what you aim to achieve',
                          ),
                          SizedBox(height: 24.h),
                          Expanded(
                            child: Column(
                              children: [
                                // CustomDropDownField(
                                //   labelShow: true,
                                //   label: 'Profession',
                                //   hintText: 'Select Profession',
                                //   value: controller.selectProfessionType,
                                //   onChanged: (newValue) {
                                //     controller.selectProfessionType.value =
                                //         newValue!;
                                //     // controller.fitnessGoals.forEach((goal) {
                                //     //   AppLogger.logD('Selected goal: $goal');
                                //     // });
                                //   },
                                //   items: controller.professionList
                                //       .map(
                                //         (value) => DropdownMenuItem(
                                //           value: value,
                                //           child: Text(value.profession ?? ''),
                                //         ),
                                //       )
                                //       .toList(),
                                // ),
                                // SizedBox(height: 20.h),

                                // CustomDropDownField(
                                //   labelShow: true,
                                //   label: 'Fitness Level',
                                //   hintText: 'Select Fitness Level',
                                //   value: controller.selectFitnessLevelType,
                                //   onChanged: (newValue) {
                                //     controller.selectFitnessLevelType.value =
                                //         newValue!;
                                //   },
                                //   items: controller.fitnessLevelList
                                //       .map(
                                //         (value) => DropdownMenuItem(
                                //           enabled: true,

                                //           value: value,
                                //           child: Text(value.fitnessLevel ?? ''),
                                //         ),
                                //       )
                                //       .toList(),
                                // ),
                                // SizedBox(height: 20.h),

                                // CustomDropDownField(
                                //   labelShow: true,
                                //   label: 'Fitness Goal',
                                //   hintText: 'Select Fitness Goal',
                                //   value: controller.selectFitnessGoalType,
                                //   onChanged: (newValue) {
                                //     controller.selectFitnessGoalType.value =
                                //         newValue!;
                                //   },
                                //   items: controller.fitnessGoalList
                                //       .map(
                                //         (value) => DropdownMenuItem(
                                //           value: value,
                                //           child: Text(value.goal ?? ''),
                                //         ),
                                //       )
                                //       .toList(),
                                // ),
                                BlacktextField(
                                  readonly: true,
                                  key: controller.professionTypeGlobalKey,
                                  isEnable: false,
                                  title: "Profession",
                                  isAstricShow: false,
                                  suffixIconSow: true,
                                  suffixIcon: Icons.arrow_drop_down,
                                  suffixIconColor: Colors.white,
                                  onTapTextField: () async {
                                    final selected =
                                        await showPopMenuFoProfession(
                                          context: context,
                                          key: controller
                                              .professionTypeGlobalKey,
                                          items: controller.professionList,
                                        );
                                    if (selected != null) {
                                      controller.selectProfessionType.value =
                                          selected;
                                      controller.professionController.text =
                                          selected.profession.toString();
                                    }
                                  },
                                  controller: controller.professionController,
                                  hintText: "Select Profession",
                                ),
                                SizedBox(height: 20.h),

                                // CustomDropDownField(
                                //   labelShow: true,
                                //   label: 'Fitness Goal',
                                //   hintText: 'Select Fitness Goal',
                                //   value: controller.selectFitnessGoalType,
                                //   onChanged: (newValue) {
                                //     controller.selectFitnessGoalType.value =
                                //         newValue!;
                                //   },
                                //   items: controller.fitnessGoalList
                                //       .map(
                                //         (value) => DropdownMenuItem(
                                //           value: value,
                                //           child: Text(value.goal ?? ''),
                                //         ),
                                //       )
                                //       .toList(),
                                // ),
                                BlacktextField(
                                  readonly: true,
                                  key: controller.fitnessLevelKey,
                                  isEnable: false,
                                  title: "Fitness Level",
                                  isAstricShow: false,
                                  suffixIconSow: true,
                                  suffixIcon: Icons.arrow_drop_down,
                                  suffixIconColor: Colors.white,
                                  onTapTextField: () async {
                                    final selected =
                                        await showPopMenuForFitnessLevel(
                                          context: context,
                                          key: controller.fitnessLevelKey,
                                          items: controller.fitnessLevelList,
                                        );
                                    if (selected != null) {
                                      controller.selectFitnessLevelType.value =
                                          selected;
                                      controller.fitnessLevelController.text =
                                          selected.fitnessLevel.toString();
                                    }
                                  },
                                  controller: controller.fitnessLevelController,
                                  hintText: "Select Fitness Level",
                                ),
                                SizedBox(height: 20.h),
                                BlacktextField(
                                  readonly: true,
                                  key: controller.fitnessGoalKey,
                                  isEnable: false,
                                  title: "Fitness Goal",
                                  isAstricShow: false,
                                  suffixIconSow: true,
                                  suffixIcon: Icons.arrow_drop_down,
                                  suffixIconColor: Colors.white,
                                  onTapTextField: () async {
                                    final selected =
                                        await showPopMenuForFitnessGoal(
                                          context: context,
                                          key: controller.fitnessGoalKey,
                                          items: controller.fitnessGoalList,
                                        );
                                    if (selected != null) {
                                      controller.selectFitnessGoalType.value =
                                          selected;
                                      controller.fitnessGoalControler.text =
                                          selected.goal.toString();
                                    }
                                  },
                                  controller: controller.fitnessGoalControler,
                                  hintText: "Select Fitness Goal",
                                ),

                                Spacer(),
                                CustomButton(
                                  buttonText: "Submit",
                                  isLoading: controller.isButtonLoading.value,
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
