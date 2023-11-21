// ignore_for_file: prefer_const_constructors

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/connect%20wallet/connectwallet_controller.dart';
import 'package:step_app/screens/auth/selectCountry/select_country_screen.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class ConnectWalletScreen extends StatelessWidget {
  ConnectWalletScreen({super.key});

  final ConnectWalletController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: MediaQuery.of(context).size.width,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage(ImageUtility.splashBgImage), fit: BoxFit.fill),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset(
                  ImageUtility.logo,
                  width: 143.w,
                  fit: BoxFit.fill,
                ),
                SizedBox(
                  height: 10.h,
                ),
                Image.asset(
                  ImageUtility.stepMintTextImage,
                  width: 143.w,
                  fit: BoxFit.fill,
                ),
                SizedBox(
                  height: 16.h,
                ),
                Text(
                  "Convert your steps into a currency to spend on products, offers and supporting charitable causes",
                  style: StyleUtility.soraRegularWhiteTextStyle
                      .copyWith(fontSize: TextSizeUtility.textSize16.sp),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 170.h),
                CustomButton(buttonText: "Connect Wallet"),
                SizedBox(
                  height: 24.h,
                ),
                CustomButton(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SelectCountryScreen()));
                  },
                  buttonText: "Sign up",
                  buttonType: ButtonType.borderType,
                ),
                SizedBox(
                  height: 16.h,
                ),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "By Creating Account you Accept ",
                    style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize13.sp,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: "Term of Use",
                        style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize13.sp,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Routes.termConditionScreen();
                            // Single tapped.
                          },
                      ),
                      TextSpan(
                        text: " and ",
                        style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize13.sp,
                        ),
                      ),
                      TextSpan(
                        text: "Privacy Policy.",
                        style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize13.sp,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Single tapped.
                            Routes.htmViewScreen();
                          },
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30.h,
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
