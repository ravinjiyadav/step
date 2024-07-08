import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';
import '../../../../utilities/color_utility.dart';
import '../../../../utilities/const_funtions.dart';
import '../../../../utilities/style_utility.dart';
import '../../../../utilities/text_size_utility.dart';
import '../../../../utilities/textfield.dart';
import '../../../../widgets/buttons/button.dart';
import '../../../../widgets/buttons/custom_button.dart';
import '../../../../widgets/no_data_found.dart';
import '../../../../widgets/textfield/validations_field.dart';
import '../../connect wallet/connectwallet_controller.dart';
import 'login_ios_controller.dart';

Widget loginHeaderText() {
  return Text(
    "LOGIN",
    textAlign: TextAlign.center,
    style: StyleUtility.headerTextStyle
        .copyWith(fontSize: 20.sp, fontWeight: FontWeight.w600),
  );
}

// Widget emailTextFieldLogin(LoginController controller) {
//   return SimpleTextField(
//       inputTextHeader: "Wallet Address",
//
//       validators: validateAddressWallet,
//       controller: controller.emailController,
//       hintText: "Wallet Address");
// }

Widget emailTextFieldLogin(LoginIosController controller) {
  return SimpleTextField(
      inputTextHeader: "Email Address",
      validators: validateEmail,
      controller: controller.emailController,
      // fillColor: Colors.white,
      hintText: "Enter your Email Address");
}

Widget passwordTextFieldLoginEmail(LoginIosController controller) {
  return Obx(() => SimpleTextField(
        inputTextHeader: "Password",
        validators: validaterequiredPass,
        controller: controller.passwordController,
        hintText: "Enter Password",
        suffixImageShow: true,
        obscureTextPass: controller.obscureTextPass.value,
        onPrefixIconTap: () {
          controller.obscureTextPass.value = !controller.obscureTextPass.value;

          print(
              'controller.passwordController-->${controller.passwordController.text}');
        },
// inputFormatter: [
//         FilteringTextInputFormatter.deny(RegExp(r'/[`*":\\{}]/')),

//         ],
      ));
}
// FilteringTextInputFormatter(RegExp("[':{}]"), allow: true),
// FilteringTextInputFormatter.deny(RegExp(r'[":{}]'))
// if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
//   return "At least 1 special character is required".tr;
// }

// FilteringTextInputFormatter.deny(
//     RegExp(r'[`":\{}]'))

Widget loginBtn(LoginIosController controller) {
  return CustomButton(
    buttonText: "LOGIN",
    onTap: () async {
      await controller.loginBtnClick();
    },
  );
}

Widget newUserRegister() {
  return RichText(
    textAlign: TextAlign.center,
    text: TextSpan(
      text: "New Users? ",
      style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
        fontSize: TextSizeUtility.textSize13.sp,
      ),
      children: <TextSpan>[
        TextSpan(
          text: "SIGN UP",
          style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
              fontSize: TextSizeUtility.textSize13.sp,
              color: ColorUtility.color5C65E1),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              Routes.signUpIosScreen();
            },
        ),
      ],
    ),
  );
}

Widget forgotpasswordBtn() {
  return Align(
    // alignment: Alignment.topLeft,
    child: TextButton(
        onPressed: () {
          showdialogForgotPassword();
        },
        style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            minimumSize: Size(50.w, 30.h),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            alignment: Alignment.centerLeft),
        child: Text(
          'Forgot Password?',
          style: StyleUtility.ts14white400Soro.copyWith(
              // color: ColorUtility.color5C65E1,
              ),
        )),
  );
}

//   User not login dialog
Future<bool> showdialogForgotPassword() async {
  final ConnectWalletController connectWalletController = Get.find();
  final showPopUp = await showDialog(
    context: Get.context!,
    barrierDismissible: false,
    barrierColor: Colors.black87.withOpacity(0.7),
    builder: (BuildContext context) {
      return WillPopScope(
          onWillPop: () {
            return Future(() => false);
          },
          child: Stack(
            children: [
              AlertDialog(
                backgroundColor: ColorUtility.bgColor,
                titlePadding: EdgeInsets.all(22.h)
                    .copyWith(bottom: 5.h, top: 8, right: 8),
                contentPadding: EdgeInsets.all(16.h).copyWith(bottom: 22.h),
                shape: RoundedRectangleBorder(
                    borderRadius: borderRadiuscircular(8.r)),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    sizedboxWidth(12),
                    Text(
                      "Forgot Password?",
                      style: StyleUtility.ts16white700SoroFBF8FF,
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 8.h),
                      child: InkWell(
                          onTap: () {
                            Navigator.of(context).pop(false);
                          },
                          child: Icon(
                            Icons.close_rounded,
                            color: Colors.white,
                            size: 24.sp,
                          )),
                    )
                  ],
                ),
                content: SizedBox(
                  width: double.infinity,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                            "To reset your password, connect your wallet for verification.",
                            textAlign: TextAlign.center,
                            style: StyleUtility.ts14white400Soro),
                      ),
                    ],
                  ),
                ),
                actionsAlignment: MainAxisAlignment.spaceEvenly,
                actions: <Widget>[
                  Button(
                    onPressed: () async {
                      // Get.back();

                      final ConnectWalletController connectWalletController =
                          Get.find();

                      await connectWalletController
                          .connectWalletAndroidBtnClick();

                      // Routes.connectWalletScreenBack();
                    },
                    buttonName: 'Connect Wallet',
                    btnWidth: getWidth(0.37),
                    btnHeight: getHeight(0.045),
                    btnfontsize: 12.sp,
                    borderRadius: borderRadiuscircular(3.r),
                  ),
                ],
              ),
              Obx(() => connectWalletController.isLoading.value
                  ? circleProgressIndCustomDialogBehv()
                  : Container())
            ],
          ));
    },
  );

  return showPopUp ?? false;
}
