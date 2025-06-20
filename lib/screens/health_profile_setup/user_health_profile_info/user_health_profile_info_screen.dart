import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/health_profile_setup/user_health_profile_info/user_health_profile_info_controller.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/gender_health_profile_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/weight_units_model.dart';
import 'package:step_app/screens/health_profile_setup/widgets/progress_bar_widget.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/widgets/pop_up/show_pop_for_gender.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/custom_drop_down_field.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';

class UserHealthProfileInfoScreen extends StatefulWidget {
  const UserHealthProfileInfoScreen({super.key});

  @override
  State<UserHealthProfileInfoScreen> createState() =>
      _HealthProfileScreenState();
}

class _HealthProfileScreenState extends State<UserHealthProfileInfoScreen> {
  final UserHealthProfileInfoController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.getGenderListApi();
    controller.getWeightUnitsAPi();
  }

  String selectedHeight = 'Select Height';

  void showHeightPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      builder: (context) {
        String selectedFeet = '4ft';
        String selectedInch = '0inch';

        return SizedBox(
          height: 250,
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
      backgroundColor: Colors.black,
      appBar: appbarOnlyTitleCenterBackgroundColorBlack(
        "Health Profile Setup",
        isBackBtnShow: true,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            FooterGifWidget(),
            Obx(
              () => controller.isLoading.value
                  ? circleProgressIndCustom()
                  : SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 20.h,
                        ),
                        //Coment
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProgressBarWidget(
                              stepIndex: 0,
                              quetionText: '1',
                              titleText: 'Your Health Profile',
                            ),
                            SizedBox(height: 24.h),
                            // CustomDropDownField(
                            //   labelShow: true,
                            //   label: 'Gender',
                            //   hintText: 'Select Gender',
                            //   value: controller.selectGenderType,
                            //   onChanged: (newValue) {
                            //     controller.selectGenderType.value = newValue;
                            //     AppLogger.logD(
                            //       'Selected gender: ${newValue.gender}',
                            //     );
                            //   },
                            //   items: controller.genderTypeList
                            //       .map(
                            //         (GenderData value) =>
                            //             DropdownMenuItem<GenderData>(
                            //               value: value,
                            //               child: Text(value.gender ?? ''),
                            //             ),
                            //       )
                            //       .toList(),
                            // ),
                             BlacktextField(
                              key: controller.genderTypeGlobalKey,
                              controller: controller.genderController,
                              isAstricShow: false,
                              title: 'Gender',
                              hintText:
                                  controller.selectGenderType.value?.gender ??
                                  'Select Gender',
                              isEnable: false,
                              suffixIconSow: true,
                              suffixIcon: Icons.arrow_drop_down,
                              suffixIconColor: Colors.white,
                              onTapTextField: () async {
                                final selected = await showPopMenuForGenderData(
                                  context: context,
                                  key: controller.genderTypeGlobalKey,
                                  items: controller.genderTypeList,
                                );
                                if (selected != null) {
                                  controller.selectGenderType.value = selected;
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
                              title: "Date of Birth",
                              readonly: true,
                              isEnable: false,
                              controller: controller.dobController,
                              onTapTextField: () {
                                controller.selectDate(context);
                              },
                              hintText: "DOB",
                              isAstricShow: false,
                              suffixWidget: InkWell(
                                onTap: () {
                                  controller.selectDate(context);
                                },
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
                                  width: 125.w,
                                  child:
                                  BlacktextField(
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
                                  //  CustomDropDownField(
                                  //   value: controller.selectWeightUnit,
                                  //   label: 'Unit',
                                  //   labelShow: true,
                                  //   hintText: 'Select Unit',
                                  //   onChanged: (newValue) {
                                  //     controller.selectWeightUnit.value =
                                  //         newValue!;

                                  //     AppLogger.logD(
                                  //       'Selected weight unit: ${newValue.unit}',
                                  //     );
                                  //   },
                                  //   items: controller.weightUnitList
                                  //       .map(
                                  //         (WeightUnitsData value) =>
                                  //             DropdownMenuItem<WeightUnitsData>(
                                  //               value: value,
                                  //               child: Text(
                                  //                 value.unit!.capitalize ?? '',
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
                                  text: controller.isHeightSelected.value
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
                                  contentPadding: EdgeInsets.only(
                                    left: 16.w,
                                    top: 12,
                                    bottom: 12,
                                    right: 8.w,
                                  ),
                                  hintText: 'Select Height',
                                  hintStyle: StyleUtility.hintTextStyle
                                      .copyWith(
                                        color: ColorUtility.color999999,
                                        fontSize: TextSizeUtility.textSize14.sp,
                                      ),
                                  labelText: 'Height',

                                  labelStyle: TextStyle(color: Colors.white),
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
                            SizedBox(height: 150.h),
                            CustomButton(
                              buttonText: "Next",
                              height: 44.h,
                              onTap: () {
                                final String weightText = controller
                                    .weightController
                                    .text
                                    .trim();

                                if (weightText.isNotEmpty &&
                                    controller.selectWeightUnit.value == null) {
                                  AppNotifier.showErrorSnackBar(
                                    message: "Please select a weight unit.",
                                  );
                                  return;
                                }

                                final isValid = controller.validateWeight();

                                if (!isValid) {
                                  AppNotifier.showErrorSnackBar(
                                    message: "Please enter a valid weight.",
                                  );
                                  controller.weightController.clear();
                                  return;
                                }

                                Routes.fitnessGoalHealthProfileScreen();
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
