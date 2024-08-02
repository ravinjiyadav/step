import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/login_signup_android_user/login_android/login_android_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/checkbox.dart';

mixin LoginScreenWidgets {
  Widget logoContentLogin() {
    return Column(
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
    );
  }

  Widget walletSignupBtn(LoginAndroidController controller) {
    return Column(
      children: [
        CustomButton(
          buttonText: deviceTypeIsIos() ? "LOGIN" : "Connect Wallet",
          onTap: () async {
            if (deviceTypeIsIos()) {
              await controller.loginIosBtnClick();
            } else {
              await controller.connectWalletAndroidBtnClick();
            }
          },
        ),
      ],
    );
  }

  Widget checkboxTermsPolicyWidget(LoginAndroidController controller) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        checkboxCustom(controller.termCondCheckBox),
        sizedboxWidth(3.0),
        Expanded(
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: "By Creating Account you Accept ",
              style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                fontSize: TextSizeUtility.textSize13.sp,
              ),
              children: <TextSpan>[
                TextSpan(
                  text: "Terms & Conditions",
                  style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                    fontSize: TextSizeUtility.textSize13.sp,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      // Routes.termConditionScreen();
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
                      // Single tapped.
                      Routes.privacyPolicyWebViewScreen();
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
