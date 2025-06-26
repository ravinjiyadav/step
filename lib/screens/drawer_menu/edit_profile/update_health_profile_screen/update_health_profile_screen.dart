import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/weight_units_model.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/widgets/pop_up/show_pop_for_gender.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/custom_drop_down_field.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/shimmer_effect_animation.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'update_health_profile_controller.dart';

class UpdateHealthProfileScreen extends StatefulWidget {
  UpdateHealthProfileScreen({super.key});

  @override
  State<UpdateHealthProfileScreen> createState() =>
      _UpdateHealthProfileScreenState();
}

class _UpdateHealthProfileScreenState extends State<UpdateHealthProfileScreen> {
  final UpdateHealthProfileController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.allApi();
  }

  String selectedFeet = '4ft';
  String selectedInch = '0inch';
  void showHeightPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      builder: (context) {
        return SizedBox(
          height: 250.sp,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Feet Picker
              Expanded(
                child: CupertinoPicker(
                  scrollController: FixedExtentScrollController(initialItem: 0),
                  backgroundColor: Colors.black,
                  itemExtent: 32,
                  onSelectedItemChanged: (int index) {
                    selectedFeet = '${index + 4}ft';
                    controller.updateHeight(selectedFeet, selectedInch);
                  },
                  children: List.generate(
                    4,
                    (index) => Text(
                      '${index + 4}ft',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
              // Inch Picker
              Expanded(
                child: CupertinoPicker(
                  scrollController: FixedExtentScrollController(initialItem: 0),
                  backgroundColor: Colors.black,
                  itemExtent: 32,
                  onSelectedItemChanged: (int index) {
                    selectedInch = '$index${index == 1 ? 'inch' : 'inches'}';
                    controller.updateHeight(selectedFeet, selectedInch);
                  },
                  children: List.generate(
                    12,
                    (index) => Text(
                      '$index${index == 1 ? 'inch' : 'inches'}',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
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
        child: SafeArea(
          child: Stack(
            children: [
              /// Background image or gif
              FooterGifWidget(),

              /// Main scrollable content
              Obx(
                () => controller.isLoading.value
                    ? ShimmerEffectWithListView()
                    : SingleChildScrollView(
                        padding: EdgeInsets.all(16.sp),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BlacktextField(
                              key: controller.genderTypeGlobalKey,
                              controller: controller.genderController,
                              title: 'Gender',
                              hintText:
                                  controller.selectGenderType1.value?.gender ??
                                  'Select Gender',
                              isEnable: false,
                              suffixIconSow: true,
                              suffixIcon: Icons.arrow_drop_down,
                              suffixIconColor: Colors.white,
                              isAstricShow: false,
                              onTapTextField: () async {
                                final selected = await showPopMenuForGenderData(
                                  context: context,
                                  key: controller.genderTypeGlobalKey,
                                  items: controller.genderTypeList1,
                                );
                                if (selected != null) {
                                  controller.selectGenderType1.value = selected;
                                  controller.genderController.text = selected
                                      .gender
                                      .toString();
                                }
                                // final selected =
                                //     await showCustomPopup<GenderData>(
                                //       context: context,
                                //       key: controller.genderTypeGlobalKey,
                                //       items: controller.genderTypeList,
                                //       itemBuilder: (item) => Column(
                                //         children: [
                                //           Text(
                                //             item.gender ?? '',
                                //             style: StyleUtility
                                //                 .soraNormalFFFFFTextStyle,
                                //           ),
                                //           SizedBox(height: 5.h),
                                //           Divider(
                                //             color: ColorUtility.colorFFFFF
                                //                 .withAlpha(20),
                                //             thickness: 0.5,
                                //           ),
                                //         ],
                                //       ),
                                //     );

                                // if (selected != null) {
                                //   controller.selectGenderType.value = selected;
                                //   controller.genderController.text =
                                //       selected.gender ?? '';
                                // }
                              },
                            ),

                            SizedBox(height: 20.h),
                            BlacktextField(
                              readonly: true,
                              isEnable: false,
                              title: "Date of Birth",
                              isAstricShow: false,
                              onTapTextField: () {
                                controller.selectDate(context);
                              },
                              controller: controller.dobController,
                              hintText: "DOB",
                              suffixWidget: InkWell(
                                child: Icon(
                                  Icons.calendar_today,
                                  color: Colors.white,
                                  size: 20.sp,
                                ),
                              ),
                            ),
                            SizedBox(height: 20.h),

                            Row(
                              children: [
                                Expanded(
                                  child: BlacktextField(
                                    controller: controller.weightController,
                                    textInputType: TextInputType.number,
                                    inputFormatter: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    title: "Weight",
                                    hintText: 'Weight',
                                    isAstricShow: false,
                                  ),
                                ),
                                SizedBox(width: 20.w),
                                SizedBox(
                                  width: 126.w,
                                  child: BlacktextField(
                                    readonly: true,
                                    key: controller.unitTypeGlobalKey,
                                    isEnable: false,
                                    title: "Unit",
                                    isAstricShow: false,
                                    onTapTextField: () async {
                                      final selected = await showPopMenuForUnit(
                                        context: context,
                                        key: controller.unitTypeGlobalKey,
                                        items: controller.weightUnitList,
                                      );
                                      if (selected != null) {
                                        controller.selectWeightUnit.value =
                                            selected;
                                        controller.unitController.text =
                                            selected.unit.toString();
                                      }
                                    },
                                    controller: controller.unitController,
                                    hintText: "Select Unit",
                                  ),

                                  // CustomDropDownField(
                                  //   value: controller.selectWeightUnit,
                                  //   label: 'Unit',
                                  //   hintText: 'Select Unit',
                                  //   labelShow: true,
                                  //   onChanged: (newValue) {
                                  //     controller.selectWeightUnit.value =
                                  //         newValue!;
                                  //   },
                                  //   items: controller.weightUnitList
                                  //       .map(
                                  //         (WeightUnitsData value) =>
                                  //             DropdownMenuItem<WeightUnitsData>(
                                  //               value: value,
                                  //               child: Text(
                                  //                 value.unit?.capitalize ?? '',
                                  //               ),
                                  //             ),
                                  //       )
                                  //       .toList(),
                                  // ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20.h),

                            Obx(
                              () => TextFormField(
                                controller: TextEditingController(
                                  text:
                                      (controller.selectedFeet.value != null &&
                                          controller.selectedInch.value != null)
                                      ? '${controller.selectedFeet.value}ft ${controller.selectedInch.value}inches'
                                      : controller.isHeightSelected.value
                                      ? controller.selectedHeight.value
                                      : '',
                                ),
                                readOnly: true,
                                style: StyleUtility.ts14white400SoroFBF8FF
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize14.sp,
                                    ),
                                onTap: () => showHeightPicker(context),
                                decoration: InputDecoration(
                                  hintText: 'Select Height',

                                  hintStyle: StyleUtility.hintTextStyle
                                      .copyWith(
                                        color: ColorUtility.color999999,
                                        fontSize: TextSizeUtility.textSize14.sp,
                                      ),
                                  labelText: 'Height',
                                  labelStyle: StyleUtility
                                      .ts14white400SoroFBF8FF
                                      .copyWith(
                                        fontSize: TextSizeUtility.textSize14.sp,
                                      ),
                                  contentPadding: EdgeInsets.only(
                                    left: 16.w,
                                    top: 12,
                                    bottom: 12,
                                    right: 8.w,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                    borderSide: BorderSide(
                                      width: 1,
                                      color: ColorUtility.colorEEEEEE,
                                    ),
                                  ),
                                  disabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                    borderSide: BorderSide(
                                      width: 1,
                                      color: ColorUtility.color686868,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                    borderSide: BorderSide(
                                      width: 1,
                                      color: ColorUtility.colorEEEEEE,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // CustomDropDownField(
                            //   labelShow: true,
                            //   label: 'Profession',
                            //   hintText: 'Select Profession',
                            //   value: controller.selectProfessionType,
                            //   onChanged: (newValue) {
                            //     controller.selectProfessionType.value =
                            //         newValue!;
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
                            SizedBox(height: 20.h),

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
                            //           value: value,
                            //           child: Text(value.fitnessLevel ?? ''),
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
                              onTapTextField: () async {
                                final selected = await showPopMenuFoProfession(
                                  context: context,
                                  key: controller.professionTypeGlobalKey,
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
                              suffixIconSow: true,
                              suffixIcon: Icons.arrow_drop_down,
                              suffixIconColor: Colors.white,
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
                              suffixIconSow: true,
                              suffixIcon: Icons.arrow_drop_down,
                              suffixIconColor: Colors.white,
                            ),
                            SizedBox(height: 20.h),
                            BlacktextField(
                              readonly: true,
                              key: controller.fitnessGoalKey,
                              isEnable: false,
                              title: "Fitness Goal",
                              isAstricShow: false,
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
                              suffixIconSow: true,
                              suffixIcon: Icons.arrow_drop_down,
                              suffixIconColor: Colors.white,
                            ),
                            SizedBox(height: 40.h),
                            CustomButton(
                              isLoading: controller.isButtonLoading.value,
                              buttonText: "Submit",
                              height: 44.h,
                              onTap: () async {
                                await controller.sendAllData();
                              },
                            ),
                            SizedBox(
                              height: 30.h,
                            ), // padding at bottom for safe scroll
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
