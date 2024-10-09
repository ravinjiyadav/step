import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class SuccessChallengeJoinedScreen extends StatelessWidget {
  const SuccessChallengeJoinedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // sizedboxheight(153.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SizedBox(
            child: Image.asset(ImageUtility.successImage),
          ),
        ),
        sizedboxheight(10.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 50.w),
          child: Text(
            "Successfully Joined 1 Day,10Km Marathon Challenge",
            textAlign: TextAlign.center,
            style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                .copyWith(fontSize: 21.sp, fontWeight: FontWeight.w700),
          ),
        ),
        sizedboxheight(130.h),
        backToHomeBtn(),
        sizedboxheight(35.h),
      ],
    ));
  }
}

Widget backToHomeBtn() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w),
    child: CustomButton(
      buttonText: "Go to Back",
      borderRadius: 5.w,
      textStyle: StyleUtility.soraBoldFFFFFTextStyle
          .copyWith(fontSize: 14.sp, color: ColorUtility.colorFBF8FF),
      onTap: () {
        Routes.challengerGroundScreen();
      },
    ),
  );
}
