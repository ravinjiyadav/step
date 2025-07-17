import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/health_profile_setup/step_first/user_health_profile_info/user_health_profile_info_controller.dart';
import 'package:step_app/screens/health_profile_setup/widgets/progress_bar_widget.dart';
import 'package:step_app/utilities/pop_up/show_pop_common.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/shimmer_effect_animation.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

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
    controller.allApiOfHealth();
  }

  String selectedFeet = '4ft';
  String selectedInch = '0inch';

  void showHeightPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      builder: (context) {
        // String selectedFeet = '4ft';
        // String selectedInch = '0inch';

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
                    selectedInch = '$index${index == 1 ? ' inch' : ' inches'}';
                    controller.updateHeight(selectedFeet, selectedInch);

                    // Future.delayed(Duration(seconds: 1), () {
                    //   Get.back();
                    // });
                  },
                  children: List.generate(
                    12,
                    (index) => Text(
                      '$index${index == 1 ? ' inch' : ' inches'}',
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
        "Profile Setup",
        isBackBtnShow: true,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            FooterGifWidget(),
            Obx(
              () => controller.isLoading.value
                  ? ShimmerEffectWithListView()
                  : SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 20.h,
                        ),
                        child: Form(
                          key: controller.formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ProgressBarWidget(
                                totalSteps:
                                    controller
                                            .getHealthProfileData
                                            .value
                                            .cityAdded ==
                                        true
                                    ? 2
                                    : 3,
                                stepIndex: 0,
                                quetionText: '1',
                                titleText: 'Your Health Profile',
                              ),
                              SizedBox(height: 24.h),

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
                                validators: validateGender,
                                onTapTextField: () async {
                                  final selected =
                                      await showPopMenuForGenderData(
                                        context: context,
                                        key: controller.genderTypeGlobalKey,
                                        items: controller.genderTypeList,
                                      );
                                  if (selected != null) {
                                    controller.selectGenderType.value =
                                        selected;
                                    controller.genderController.text = selected
                                        .gender
                                        .toString();
                                  }
                                },
                              ),

                              SizedBox(height: 20.h),
                              BlacktextField(
                                title: "Date of Birth",
                                readonly: true,
                                isEnable: false,
                                validators: validateDob,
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
                                      textInputType:
                                          TextInputType.numberWithOptions(
                                            decimal: true,
                                          ),
                                      inputFormatter: [
                                        FilteringTextInputFormatter.allow(
                                          RegExp(r'^\d*\.?\d{0,2}'),
                                        ),
                                      ],
                                      title: "Weight",
                                      hintText: 'Weight',
                                      validators: validateWeight,
                                      isAstricShow: false,
                                    ),
                                  ),
                                  SizedBox(width: 20.w),
                                  SizedBox(
                                    width: 130.w,
                                    child: BlacktextField(
                                      readonly: true,
                                      key: controller.unitTypeGlobalKey,
                                      isEnable: false,
                                      title: "Unit",
                                      isAstricShow: false,
                                      validators: validateWeightUnit,
                                      onTapTextField: () async {
                                        final selected =
                                            await showPopMenuForUnit(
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
                                      suffixIconSow: true,
                                      suffixIcon: Icons.arrow_drop_down,
                                      suffixIconColor: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20.h),
                              Obx(
                                () => TextFormField(
                                  controller: TextEditingController(
                                    text:
                                        // (controller.selectedFeet.value !=
                                        //         null &&
                                        //     controller.selectedInch.value !=
                                        //         null)
                                        // ?
                                        '${controller.selectedFeet.value} ft ${controller.selectedInch.value} inches',
                                    // : controller.isHeightSelected.value
                                    // ? controller.selectedHeight.value
                                    // : '',
                                  ),
                                  readOnly: true,
                                  style: StyleUtility.ts14white400SoroFBF8FF
                                      .copyWith(
                                        fontSize: TextSizeUtility.textSize14.sp,
                                      ),
                                  onTap: () => showHeightPicker(context),
                                  validator: validateHeight,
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
                                          fontSize:
                                              TextSizeUtility.textSize14.sp,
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
                                    errorStyle: StyleUtility
                                        .soraRegularC80000extStyle
                                        .copyWith(fontSize: 12.sp),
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

                              SizedBox(height: 130.h),
                              CustomButton(
                                buttonText: "Next",
                                height: 44.h,
                                onTap: () {
                                  if (controller.formKey.currentState == null ||
                                      !controller.formKey.currentState!
                                          .validate()) {
                                    return;
                                  } else {
                                    final String weightText = controller
                                        .weightController
                                        .text
                                        .trim();

                                    if (weightText.isNotEmpty &&
                                        controller.selectWeightUnit.value ==
                                            null) {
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
                                  }
                                },
                              ),
                            ],
                          ),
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
