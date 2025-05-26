import 'package:flutter/material.dart';
import 'package:flutter_picker_plus/picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/health_profile/health_profile_controller.dart';
import 'package:step_app/screens/health_profile/widgets/progress_bar_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/textfield/textfield.dart';

class AgeHealthProfileScreen extends StatefulWidget {
  const AgeHealthProfileScreen({super.key});

  @override
  State<AgeHealthProfileScreen> createState() => _AgeHealthProfileScreenState();
}

class _AgeHealthProfileScreenState extends State<AgeHealthProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final HealthProfileController controller = Get.find();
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
                  stepIndex: 1,
                  quetionText: '2',
                  titleText: 'Age',
                ),
                SizedBox(
                  height: 24.h,
                ),
                InkWell(
                  onTap: () {
                    print("Tapped");
                    showModalBottomSheetAge(controller, Get.context!);
                  },
                  child: Text(
                    'How old are you?',
                    style: StyleUtility.soraBoldFBF8FFTextStyle
                        .copyWith(fontSize: 16.sp),
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                // GenderSelectionWidget(
                //   controller: controller,
                //   index: 1,
                //   genderText: 'Male',
                //   image: ImageUtility.maleIcon,
                // ),
                // GenderSelectionWidget(
                //   controller: controller,
                //   index: 2,
                //   genderText: 'Female',
                //   image: ImageUtility.femaleIcon,
                // ),
                // GenderSelectionWidget(
                //   controller: controller,
                //   index: 3,
                //   genderText: 'Other',
                //   image: ImageUtility.otherIcon,
                // ),
                InkWell(
                  onTap: () {
                    print("Tapped");
                    showModalBottomSheetAge(controller, Get.context!);
                  },
                  child: SimpleTextField(
                      readOnly: true,
                      suffix: InkWell(
                        onTap: () {},
                        child: Container(
                          width: 38,
                          padding: EdgeInsets.all(6.0),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.0),
                              gradient: LinearGradient(
                                  colors: ColorUtility.blueGradientColor)),
                          child: SizedBox(
                              height: 16.h,
                              width: 16.w,
                              child: Image.asset(ImageUtility.copy)),
                        ),
                      ),
                      fillColor: ColorUtility.color000000,
                      controller: TextEditingController(),
                      hintText: 'age',
                      enabled: true),
                ),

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
                        onTap: () {
                          // controller.updateGenderApi();
                        },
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
                          // controller.updateGenderApi();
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

void showModalBottomSheetAge(controller, context) {
  showModalBottomSheet(
    context: context,
    // backgroundColor:
    //     Colors.transparent, // Keep transparent to show custom picker design
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.only(top: 10),
        child: Picker(
          adapter: NumberPickerAdapter(data: [
            NumberPickerColumn(begin: 5, end: 100),
          ]),
          title: Text(
            'Your Age',
            style: TextStyle(color: Colors.white),
          ),
          selectedTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          backgroundColor: Colors.black,
          reversedOrder: true,
          cancelText: 'Cancel',
          confirmText: 'Confirm',
          cancelTextStyle: TextStyle(color: Colors.white70),
          confirmTextStyle: TextStyle(color: Colors.lightBlueAccent),
          onCancel: () {
            Get.back();
          },
          onConfirm: (Picker picker, List<int> value) {
            controller.selectedAge = picker.getSelectedValues()[0];
            print('Selected age: ${controller.selectedAge}');
            Navigator.of(context).pop(); // Dismiss after confirm
          },
        ).makePicker(),
      );
    },
  );
}

class AgePickerScreen extends StatelessWidget {
  void showAgePicker(BuildContext context) {
    Picker(
      adapter: NumberPickerAdapter(data: [
        NumberPickerColumn(begin: 10, end: 100),
      ]),
      title: Text(
        'Your Age',
        style: TextStyle(color: Colors.white),
      ),
      selectedTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
      backgroundColor: Colors.black,
      cancelText: 'Cancel',
      confirmText: 'Confirm',
      cancelTextStyle: TextStyle(color: Colors.white70),
      confirmTextStyle: TextStyle(color: Colors.lightBlueAccent),
      onConfirm: (Picker picker, List<int> value) {
        int selectedAge = picker.getSelectedValues()[0];
        print('Selected age: $selectedAge');
        // You can update a GetX controller here or a state variable
      },
    ).showModal(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: ElevatedButton(
          onPressed: () => showAgePicker(context),
          child: Text("Select Age"),
        ),
      ),
    );
  }
}
