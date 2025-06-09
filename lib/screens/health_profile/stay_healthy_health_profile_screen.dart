import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
// import 'package:step_app/utilities/color_utility.dart';

class StayHealthyHealthProfileScreen extends StatelessWidget {
  const StayHealthyHealthProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ColorUtility.color0E0E0F,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 80.h),
              SizedBox(child: Image.asset(ImageUtility.stayHealthyImage)),
              SizedBox(height: 24.h),
              Text(
                'Update Your Health Profile',
                style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                  fontSize: 20.sp,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Stay Healthy, Stay Ahead!',
                style: StyleUtility.soraSemiBoldFBF8FFTextStyle.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.italic,
                  color: ColorUtility.colorD5D5D5,
                ),
              ),
              Spacer(),
              CustomButton(
                buttonText: 'Update Now',
                onTap: () {
                  Routes.healthProfileScreen();
                },
              ),
              SizedBox(height: 70.h),
            ],
          ),
        ),
      ),
    );
  }
}
