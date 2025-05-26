import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/health_profile/health_profile_controller.dart';
import 'package:step_app/screens/health_profile/widgets/progress_bar_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/textfield/textfield.dart';

class HeightHealthProfileScreen extends StatelessWidget {
   HeightHealthProfileScreen({super.key});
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
                  stepIndex: 3,
                  quetionText: '4',
                  titleText: 'Height',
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
                    'Height?',
                    style: StyleUtility.soraBoldFBF8FFTextStyle
                        .copyWith(fontSize: 16.sp),
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                InkWell(
                  onTap: () {},
                  child: SimpleTextField(
                      readOnly: true,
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
    );}
}