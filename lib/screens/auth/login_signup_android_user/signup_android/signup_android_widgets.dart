import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/login_signup_android_user/signup_android/signup_android_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/testbutton.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

Widget signupHeaderText() {
  return Text(
    // "Register With Us",
    "Please fill in the details below",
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
Widget pleaseConnectWithMetamaskBtn(SignUpAndoridController controller) {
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

Widget emailTextFieldSignup(SignUpAndoridController controller) {
  return SimpleTextField(
      inputTextHeader: "Email Address",

      // star: false,
      validators: validateEmail,
      controller: controller.emailController,
      // fillColor: Colors.white,
      hintText: "Enter your email address");
}

Widget connectedWalletTextFieldSignup(SignUpAndoridController controller) {
  return SimpleTextField(
      inputTextHeader: "Connected Wallet",

      // star: false,
      // validators: validateEmail,
      controller: controller.connectedWalletController,
      // fillColor: Colors.white,
      readOnly: true,
      hintText: "Wallet address");
}

// Widget passwordTextFieldSignUp(SignUpController controller) {
//   return SimpleTextField(
//       inputTextHeader: "Password",
//       // star: false,
//       validators: validatePassword,
//       controller: controller.passwordController,
//       // fillColor: Colors.white,
//       hintText: "Enter Password");
// }

// Widget cnfPasswordTextFieldSignUp(SignUpController controller) {
//   return SimpleTextField(
//       inputTextHeader: "Confirm Password",
//       // star: false,
//       validators: (val) {
//         return validateCnfPassword(controller.passwordController.text,
//             controller.cnfPasswordController.text);
//       },
//       controller: controller.cnfPasswordController,
//       // fillColor: Colors.white,
//       hintText: "Enter Confirm Password");
// }///

Widget referralIdTextFieldSignUp(SignUpAndoridController controller) {
  return SimpleTextField(
      inputTextHeader: "Referral Id(Optional)",
      // star: false,
      // validators: Validators(Get.context!).validatorName,
      controller: controller.referralIdController,
      // fillColor: Colors.white,
      hintText: "Eg. 0x0000000000");
}

Widget connectWalletBtnSignup(SignUpAndoridController controller) {
  return CustomButton(
    buttonText: "Submit",
    onTap: () async {
      await removeFocusTwo();
      if (controller.signupformKey.currentState!.validate()) {
        if (controller.referralIdController.text.isNotEmpty) {
          await controller.signupBtnClick();
        } else {
          CommonMethod.showSignUpReferralConfirm(() {
            controller.signupBtnClick();
          }, Get.context!);
        }
      }
    },
  );
}
