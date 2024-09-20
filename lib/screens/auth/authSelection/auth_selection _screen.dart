import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/utilities/enum.dart';


class AuthSelectionScreen extends StatefulWidget {
  const AuthSelectionScreen({super.key});

  @override
  State<AuthSelectionScreen> createState() => _AuthSelectionScreenState();
}

class _AuthSelectionScreenState extends State<AuthSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: MediaQuery.of(context).size.width,
      height: double.infinity,
      decoration: BoxDecoration(
          image: decorationAssetImage(ImageUtility.splashBgImage)),
      child: SafeArea(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Column(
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
                      "Step into a Healthier and Wealthier lifestyle with Stepmint!",
                      style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize16.sp,
                          color: ColorUtility.colorFFFFF.withOpacity(0.70)),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                SizedBox(height: 200.h),
                Column(
                  children: [
                    CustomButton(
                      buttonText: "LOGIN",
                      onTap: () async {
                        Routes.loginScreen();
                      },
                    ),
                    sizedboxheight(20.h),
                    CustomButton(
                      buttonText: "SIGN UP",
                      buttonType: ButtonType.borderType,
                      onTap: () {
                         Routes.signupEmailScreen();
                      },
                    )
                  ],
                ),
                SizedBox(
                  height: 30.h,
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
                        text: "Term of Use ",
                        style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize13.sp,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Routes.termConditionWebViewScreen();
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
                            Routes.privacyPolicyWebViewScreen();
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
