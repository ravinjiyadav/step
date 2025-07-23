import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/auth/selectCountry/select_country_controller.dart';
import 'package:step_app/screens/auth/selectCountry/selectcounty_widget.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';

class SelectCountryScreen extends StatelessWidget {
  SelectCountryScreen({super.key});

  final SelectCountryController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtility.color0D0D0E,
      body: SafeArea(
        child: Obx(
          () => controller.isLoading.value
              ? circleProgressIndCustom()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedboxheight(25.0),
                    appBarCountry(),
                    sizedboxheight(25.0),
                    textNote(),
                    sizedboxheight(15.0),
                    countryList(controller),
                    sizedboxheight(25.0),
                  ],
                ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(bottom: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomButton(
              onTap: () {
                controller.continueBtnClick();
              },
              buttonText: AppStrings.buttonContinue,
            ),
            SizedBox(height: 35.h),
          ],
        ),
      ),
    );
  }
}
