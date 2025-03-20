import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/graident_text.dart';

class WarningMessageScreen extends StatelessWidget {
  const WarningMessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            width: getWidth(),
            height: getHeight(),
            decoration: commonDecorationImageBg(),
            // decoration: BoxDecoration(
            //   gradient:
            //       LinearGradient(colors: ColorUtility.gardientWarningBgColor),
            // ),
            child: Stack(children: [
              SafeArea(
                  child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    AppBar(
                      backgroundColor: Colors.transparent,
                      automaticallyImplyLeading: false,
                    ),
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(children: [
                          Image.asset(
                            ImageUtility.logo,
                            width: 80.w,
                            fit: BoxFit.contain,
                          ),
                          Image.asset(
                            ImageUtility.stepMintTextImage,
                            width: 95.w,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 49.h,
                          ),
                          Image.asset(
                            ImageUtility.warningImage,
                            width: 95.w,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          GradientText(
                            "Important Warning Message",
                            gradient: gradient,
                            style: StyleUtility.soraBoldE8E8E8TextStyle
                                .copyWith(fontSize: 20.sp),
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          Text(
                            "03 January 2025, 12:15 AM - 2:15 AM (IST) All StepMint services will be temporarily unavailable during this time.",
                            style: StyleUtility.soraRegularFFFFFTextStyle
                                .copyWith(fontSize: 12.sp),
                          ),
                          SizedBox(
                            height: 27.h,
                          ),
                          CustomButton(buttonText: "Continue")
                        ])),
                  ],
                ),
              ))
            ])));
  }
}
