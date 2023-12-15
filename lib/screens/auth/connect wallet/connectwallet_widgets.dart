import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/connect%20wallet/connectwallet_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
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
          "Convert your steps into a currency to spend on products, offers and supporting charitable causes",
          style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
              fontSize: TextSizeUtility.textSize16.sp,
              color: ColorUtility.colorFFFFF.withOpacity(0.70)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget walletSignupBtn(ConnectWalletController controller) {
    return Column(
      children: [
        CustomButton(
          buttonText: "Connect Wallet",
          onTap: () async {
            await controller.connectWalletBtnClick();
          },
        ),
        SizedBox(
          height: 24.h,
        ),
        CustomButton(
          onTap: () {
            if (controller.termCondCheckBox.value == false) {
              CommonMethod.showSuccessToast(
                  msg: "Please Check Terms & Condition and Privacy Policy",
                  isSuccess: false);
              return;
            }
            Routes.signUpSceen();
          },
          buttonText: "Sign up",
          buttonType: ButtonType.borderType,
        ),
      ],
    );
  }

  Widget checkboxTermsPolicyWidget(ConnectWalletController controller) {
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
                  text: "Term of Use",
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
