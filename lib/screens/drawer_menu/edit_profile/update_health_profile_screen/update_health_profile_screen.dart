import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/health_profile/health_profile_model/gender_health_profile_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/weight_units_model.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/custom_drop_down_field.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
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
    controller.getHealthProfileDataApi();
    controller.getGenderListApi();
    controller.getWeightUnitsAPi();
    controller.getFitnessGoalListApi();
    controller.getFitnessLevelListApi();
    controller.getProfessionListApi();
  }

  void showHeightPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      builder: (context) {
        String selectedFeet = '4ft';
        String selectedInch = '0inch';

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
        child: Stack(
          children: [
            FooterGifWidget(),
            Obx(
              () => controller.isLoading.value
                  ? CircularProgressIndicator()
                  : Padding(
                      padding: EdgeInsets.all(16.sp),
                      child: Column(
                        children: [
                          CustomDropDownField(
                            labelShow: true,
                            label: 'Gender',
                            hintText: 'Select Gender',
                            value: controller.selectGenderType,
                            onChanged: (newValue) {
                              controller.selectGenderType.value = newValue;
                              AppLogger.logD(
                                'Selected gender: ${newValue.gender}',
                              );
                            },
                            items: controller.genderTypeList
                                .map(
                                  (GenderData value) =>
                                      DropdownMenuItem<GenderData>(
                                        value: value,
                                        child: Text(value.gender ?? ''),
                                      ),
                                )
                                .toList(),
                          ),
                          SizedBox(height: 20.h),
                          BlacktextField(
                            title: "Date of Birth",
                            controller: controller.dobController,
                            hintText: "DOB",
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
                                  title: "Weight",
                                  hintText: 'Weight',
                                ),
                              ),
                              SizedBox(width: 20.w),
                              SizedBox(
                                width: 125.w,
                                child: CustomDropDownField(
                                  value: controller.selectWeightUnit,
                                  onChanged: (newValue) {
                                    controller.selectWeightUnit.value =
                                        newValue!;
                                    // controller.selectWeightUnit.value =
                                    //     newValue!;
                                    AppLogger.logD(
                                      'Selected weight unit: ${newValue.unit}',
                                    );
                                    // controller.weightUnitList.forEach((goal) {
                                    //   AppLogger.logD('Selected goal: $goal');
                                    // });
                                  },
                                  items: controller.weightUnitList
                                      .map(
                                        (WeightUnitsData value) =>
                                            DropdownMenuItem<WeightUnitsData>(
                                              value: value,
                                              child: Text(
                                                value.unit!.capitalize ?? '',
                                              ),
                                            ),
                                      )
                                      .toList(),
                                ),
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
                              style: TextStyle(color: Colors.white),
                              onTap: () => showHeightPicker(context),
                              decoration: InputDecoration(
                                hintText: 'Select Height',
                                hintStyle: TextStyle(color: Colors.white60),
                                labelText: controller.isHeightSelected.value
                                    ? 'Height'
                                    : null,
                                labelStyle: TextStyle(color: Colors.white),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: BorderSide(color: Colors.white),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: BorderSide(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),

                          CustomDropDownField(
                            labelShow: true,
                            label: 'Profession',
                            value: controller.selectProfessionType,
                            onChanged: (newValue) {
                              controller.selectProfessionType.value = newValue!;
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
            ),
          ],
        ),
      ),
    );
  }
}
