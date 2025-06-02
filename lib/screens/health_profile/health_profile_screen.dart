import 'package:flutter/material.dart';
import 'package:flutter_picker_plus/picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/health_profile/health_profile_controller.dart';
import 'package:step_app/screens/health_profile/health_profile_model/gender_health_profile_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/weight_units_model.dart';
import 'package:step_app/screens/health_profile/widgets/progress_bar_widget.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/custom_drop_down_field.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';

class HealthProfileScreen extends StatefulWidget {
  const HealthProfileScreen({super.key});

  @override
  State<HealthProfileScreen> createState() => _HealthProfileScreenState();
}

class _HealthProfileScreenState extends State<HealthProfileScreen> {
  final HealthProfileController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.getGenderListApi();
    controller.getWeightUnitsAPi();
  }

  String selectedHeight = 'Select Height';

  final int minFeet = 4;
  final int maxFeet = 7;

  List<String> get feetList =>
      List.generate(maxFeet - minFeet + 1, (i) => '${minFeet + i}ft');
  List<String> inchList = List.generate(12, (i) => '${i}in');

  void showHeightPicker() {
    Picker(
      containerColor: Colors.black,
      adapter: PickerDataAdapter<String>(
        pickerData: [feetList, inchList],
        isArray: true,
      ),
      selecteds: [1, 2], // 5ft 2in by default
      hideHeader: true,
      backgroundColor: Colors.black,
      itemExtent: 42,
      height: 200,
      textStyle: TextStyle(color: Colors.white70, fontSize: 18),
      selectedTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      cancelText: '',
      confirmText: '',
      onConfirm: (Picker picker, List<int> selected) {
        setState(() {
          selectedHeight = '${feetList[selected[0]]} ${inchList[selected[1]]}';
        });
      },
    ).showDialog(context);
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
                    ? Center(child: CircularProgressIndicator())
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProgressBarWidget(
                            stepIndex: 0,
                            quetionText: '1',
                            titleText: 'Your Health Profile',
                          ),
                          SizedBox(height: 24.h),
                          CustomDropDownField(
                            labelShow: true,
                            label: 'Gender',
                            hintText: 'Select Gender',
                            // value: controller.dropdownGender,
                            //  value: controller.selectGenderType,
                            //     onChanged: (Object? newValue) {
                            //       controller.selectGenderType.value = newValue as GenderHealthModel;
                            //       // controller.fitnessGoals.forEach((goal) {
                            //       //   AppLogger.logD('Selected goal: $goal');
                            //       // });
                            //     },
                            //     items: controller.genderList
                            //         .map((String value) => DropdownMenuItem<String>(
                            //               value: value,
                            //               child: Text(value),
                            //             ))
                            //         .toList(),
                            value: controller.selectGenderType,
                            onChanged: (Object? newValue) {
                              controller.selectGenderType.value =
                                  newValue as Data;
                              AppLogger.logD(
                                'Selected gender: ${newValue.gender}',
                              );
                            },
                            items: controller.genderTypeList
                                .map(
                                  (Data value) => DropdownMenuItem<Data>(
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
                            // suffixImage: ,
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

                            // validators: validateEmail,
                          ),
                          SizedBox(height: 20.h),
                          Row(
                            children: [
                              Expanded(
                                child: BlacktextField(
                                  controller: controller.weightController,
                                  textInputType: TextInputType.number,
                                  title: "Weight (In Kg )",
                                  hintText: 'Weight',
                                ),
                              ),
                              SizedBox(width: 20.w),
                              SizedBox(
                                width: 125.w,
                                child: CustomDropDownField(
                                  value: controller.selectWeightUnit,
                                  onChanged: (newValue) {
                                    selectedHeight = newValue.toString();
                                    // controller.selectWeightUnit.value =
                                    //     newValue!;
                                    // AppLogger.logD(
                                    //   'Selected weight unit: ${newValue.unit}',
                                    // );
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
                          CustomDropDownField(
                            labelShow: true,
                            label: 'Height',
                            hintText: 'Select Height',
                            onTap: showHeightPicker,
                            value: controller.selectWeightUnit,
                            onChanged: (Object? newValue) {
                              controller.selectWeightUnit.value =
                                  newValue! as WeightUnitsData?;
                              // controller.fitnessGoals.forEach((goal) {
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
                          Spacer(),

                          // Center(
                          //   child: Column(
                          //     mainAxisSize: MainAxisSize.min,
                          //     children: [
                          //       /// Label
                          //       Align(
                          //         alignment: Alignment.centerLeft,
                          //         child: RichText(
                          //           text: TextSpan(
                          //             text: 'Height ',
                          //             style: TextStyle(
                          //               color: Colors.white,
                          //               fontSize: 14,
                          //             ),
                          //             children: [
                          //               TextSpan(
                          //                 text: '*',
                          //                 style: TextStyle(
                          //                   color: Colors.red,
                          //                   fontSize: 14,
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //         ),
                          //       ),
                          //       SizedBox(height: 8),

                          /// Fake Dropdown
                          // GestureDetector(
                          //   onTap: showHeightPicker,
                          //   child: Container(
                          //     height: 48,
                          //     padding: EdgeInsets.symmetric(
                          //       horizontal: 12,
                          //     ),
                          //     decoration: BoxDecoration(
                          //       color: Colors.transparent,
                          //       borderRadius: BorderRadius.circular(6),
                          //       border: Border.all(
                          //         color: Colors.white24,
                          //       ),
                          //     ),
                          //     child: Row(
                          //       mainAxisAlignment:
                          //           MainAxisAlignment.spaceBetween,
                          //       children: [
                          //         Text(
                          //           selectedHeight,
                          //           style: TextStyle(
                          //             color:
                          //                 selectedHeight ==
                          //                     'Select Height'
                          //                 ? Colors.white38
                          //                 : Colors.white,
                          //             fontSize: 16,
                          //           ),
                          //         ),
                          //         Icon(
                          //           Icons.arrow_drop_down,
                          //           color: Colors.white,
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          // ),
                          CustomButton(
                            buttonText: "Next",
                            height: 44.h,
                            onTap: () {
                              Routes.fitnessGoalHealthProfileScreen();
                            },
                          ),
                          //     ],
                          //   ),
                          // ),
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
