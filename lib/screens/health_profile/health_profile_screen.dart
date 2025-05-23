import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/health_profile/health_profile_controller.dart';
import 'package:step_app/screens/health_profile/widgets/gender_selection_widget.dart';
import 'package:step_app/screens/health_profile/widgets/progress_bar_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class HealthProfileScreen extends StatelessWidget {
  const HealthProfileScreen({super.key});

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
                  stepIndex: 0,
                  quetionText: '1',
                  titleText: 'Gender',
                ),
                SizedBox(
                  height: 24.h,
                ),
                Text(
                  'Which gender do you identify with?',
                  style: StyleUtility.soraBoldFBF8FFTextStyle
                      .copyWith(fontSize: 16.sp),
                ),
                GenderSelectionWidget(
                  controller: controller,
                  index: 1,
                  genderText: 'Male',
                  image: ImageUtility.maleIcon,
                ),
                GenderSelectionWidget(
                  controller: controller,
                  index: 2,
                  genderText: 'Female',
                  image: ImageUtility.femaleIcon,
                ),
                GenderSelectionWidget(
                  controller: controller,
                  index: 3,
                  genderText: 'Other',
                  image: ImageUtility.otherIcon,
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
                          Routes.ageHealthProfileScreen();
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

