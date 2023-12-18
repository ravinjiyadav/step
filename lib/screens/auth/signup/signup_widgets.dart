import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/auth/signup/signup_controller.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';
import 'package:form_validation/form_validation.dart';

Widget signupHeaderText() {
  return Text(
    "Register With Us",
    style: StyleUtility.headerTextStyle
        .copyWith(fontSize: 24.sp, fontWeight: FontWeight.w600),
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

Widget emailTextFieldSignup(SignUpController controller) {
  return SimpleTextField(
      inputTextHeader: "Email Address",

      // star: false,
      // validators: validateEmail,
      validators: (value) {
        final validator = Validator(
          validators: [const RequiredValidator(), const EmailValidator()],
        );

        return validator.validate(
          label: 'Email',
          value: value,
        );
      },
      controller: controller.emailController,
      // fillColor: Colors.white,
      hintText: "Enter Your Email Address");
}

Widget passwordTextFieldSignUp(SignUpController controller) {
  return SimpleTextField(
      inputTextHeader: "Password",
      // star: false,
      validators: validatePassword,
      controller: controller.passwordController,
      // fillColor: Colors.white,
      hintText: "Enter Password");
}

Widget cnfPasswordTextFieldSignUp(SignUpController controller) {
  return SimpleTextField(
      inputTextHeader: "Confirm Password",
      // star: false,
      validators: (val) {
        return validateCnfPassword(controller.passwordController.text,
            controller.cnfPasswordController.text);
      },
      controller: controller.cnfPasswordController,
      // fillColor: Colors.white,
      hintText: "Enter Confirm Password");
}

Widget referralIdTextFieldSignUp(SignUpController controller) {
  return SimpleTextField(
      inputTextHeader: "Referral Id(Optional)",
      // star: false,
      // validators: Validators(Get.context!).validatorName,
      controller: controller.referralIdController,
      // fillColor: Colors.white,
      hintText: "Eg. 0x0000000000");
}

Widget connectWalletBtnSignup(SignUpController controller) {
  return CustomButton(
    buttonText: "Register",
    onTap: () async {
      await controller.signupBtnClick();
    },
  );
}
