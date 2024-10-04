import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/login_signup_ios_users/signup_ios/signup_ios_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/testbutton.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

import '../../../../utilities/color_utility.dart';

AppBar backBtnAppbar() {
  return AppBar(
    backgroundColor: Colors.transparent,
    leading: InkWell(
      onTap: () {
        Get.back();
      },
      child: Icon(
        Icons.arrow_back_ios,
        size: 20.h,
        color: ColorUtility.whiteColor,
      ),
    ),
  );
}

Widget signupHeaderTextSignupEmail() {
  return Text(
    // "Register With Us",
    "Please fill the details below",
    textAlign: TextAlign.center,
    style: StyleUtility.headerTextStyle
        .copyWith(fontSize: 20.sp, fontWeight: FontWeight.w600),
  );
}

// Widget pleaseConnectWithMetamaskBtn(SignUpController controller) {
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//       SizedBox(
//         width: 27.w,
//         height: 24.h,
//         child: Image.asset(ImageUtility.metamask),
//       ),
//       sizedboxWidth(5),
//       Obx(() => textButtonCustom(
//               controller.walletAddress.value != ""
//                   ? "Metamask Connected"
//                   : "Please Connect metamask", onPressed: () {
//             controller.connectWalletBtnClick();
//           }))
//     ],
//   );
// }
Widget pleaseConnectWithMetamaskBtn(SignUpIosController controller) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.w),
    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 5.h),
    decoration: BoxDecoration(
        border: borderCustom(), borderRadius: borderRadiuscircular(8.r)),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 27.w,
          height: 24.h,
          child: Image.asset(ImageUtility.metamask),
        ),
        sizedboxWidth(5),
        textButtonCustom(" Disconnect Wallet ", onPressed: () {
          Routes.loginAndroidScreen();
        })
      ],
    ),
  );
}

Widget emailTextFieldSignupSignupEmail(SignUpIosController controller) {
  return SimpleTextField(
      inputTextHeader: "Email Address",

      // star: false,
      validators: validateEmail,
      controller: controller.emailController,
      // fillColor: Colors.white,
      hintText: "Enter Your Email Address");
}

Widget walletTextFieldSignupEmail(SignUpIosController controller) {
  return SimpleTextField(
      inputTextHeader: "Wallet Address",
      controller: controller.walletAddressController,
      validators: validateAddressWallet,
      hintText: "Wallet Address");
}

Widget passwordTextFieldSignUp(SignUpIosController controller) {
  return Obx(() => SimpleTextField(
        inputTextHeader: "Password",
        // star: false,
        validators: validatePassword,
        controller: controller.passwordController,
        // fillColor: Colors.white,
        hintText: "Enter Password",
        suffixImageShow: true,
        obscureTextPass: controller.obscureTextPass1.value,
        onPrefixIconTap: () {
          controller.obscureTextPass1.value =
              !controller.obscureTextPass1.value;
        },
      ));
}

Widget cnfPasswordTextFieldSignUp(SignUpIosController controller) {
  return Obx(() => SimpleTextField(
        inputTextHeader: "Confirm Password",
        // star: false,
        validators: (val) {
          return validateCnfPassword(controller.passwordController.text,
              controller.cnfPasswordController.text);
        },
        controller: controller.cnfPasswordController,
        // fillColor: Colors.white,
        hintText: "Enter Confirm Password",
        suffixImageShow: true,
        obscureTextPass: controller.obscureTextPass2.value,
        onPrefixIconTap: () {
          controller.obscureTextPass2.value =
              !controller.obscureTextPass2.value;
        },
      ));
}

Widget referralIdTextFieldSignupEmail(SignUpIosController controller) {
  return SimpleTextField(
      inputTextHeader: "Referral Id(Optional)",
      // star: false,
      // validators: Validators(Get.context!).validatorName,
      controller: controller.referralIdController,
      // fillColor: Colors.white,
      hintText: "Eg. 0x0000000000");
}

Widget connectWalletBtnSignupEmail(SignUpIosController controller) {
  return CustomButton(
    buttonText: "SUBMIT",
    onTap: () async {
      // await controller.signupBtnClick();

      await removeFocusTwo();
      if (controller.signupformKey.currentState!.validate()) {
        if (controller.referralIdController.text.isNotEmpty) {
           await controller.signupBtnClick();
        } else {
          CommonMethod.showSignUpReferralConfirm(() async {
             await controller.signupBtnClick();
          }, Get.context!);
        }
      }
    },
  );
}
