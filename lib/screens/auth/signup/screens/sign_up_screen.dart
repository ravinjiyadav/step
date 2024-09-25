// ignore_for_file: avoid_print
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/signup/controller/sign_up_controller_resigned.dart';
import 'package:step_app/screens/auth/signup/screens/signu_up_qr_code.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/graident_text.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  String? code;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: getWidth(),
      height: getHeight(),
      decoration: commonDecorationImageBg(),
      child: SafeArea(
        child: SingleChildScrollView(
            child: GetBuilder<SignUpController>(
          builder: (controller) => Form(
            key: controller.formKey,
            child: Column(
              children: [
                onlyBackBtnappbar(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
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
                      sizedboxheight(20.h),
                      Text(
                        "Create an account",
                        style: StyleUtility.ts24white600SoroFBF8FF,
                      ),
                      SizedBox(
                        height: 25.h,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: BlacktextField(
                              controller: controller.firstNameController,
                              title: "First Name",
                              hintText: "First Name",
                              validators: validateFirstName,
                              enabledBorderColor: ColorUtility.color202020,
                              focusedBorderColor: ColorUtility.color202020,
                              fillColor: ColorUtility.color202020,
                              borderRadius: BorderRadius.circular(5.r),
                            ),
                          ),
                          sizedboxWidth(15.w),
                          Expanded(
                            child: BlacktextField(
                              controller: controller.lastNameController,
                              title: "Last Name",
                              validators: validateLastName,
                              hintText: "Last Name",
                              enabledBorderColor: ColorUtility.color202020,
                              focusedBorderColor: ColorUtility.color202020,
                              fillColor: ColorUtility.color202020,
                              borderRadius: BorderRadius.circular(5.r),
                            ),
                          ),
                        ],
                      ),
                      sizedboxheight(5.h),
                      BlacktextField(
                        title: "Password",
                        hintText: "*******",
                        suffixImage: 'password',
                        validators: validaterequiredPass,
                        controller: controller.passwordController,
                        enabledBorderColor: ColorUtility.color202020,
                        focusedBorderColor: ColorUtility.color202020,
                        fillColor: ColorUtility.color202020,
                        passwordObscure: controller.obscureTextPass,
                        onTapObscure: () {
                          controller.obscureTextPass =
                              !controller.obscureTextPass;
                          controller.update();
                        },
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      sizedboxheight(5.h),
                      BlacktextField(
                        controller: controller.confirmPasswordController,
                        title: "Confirm Password",
                        hintText: "*******",
                        suffixImage: 'password',
                        validators: (val) {
                          return validateCnfPassword(
                              controller.passwordController.text,
                              controller.confirmPasswordController.text);
                        },
                        enabledBorderColor: ColorUtility.color202020,
                        focusedBorderColor: ColorUtility.color202020,
                        fillColor: ColorUtility.color202020,
                        passwordObscure: controller.obscureTextConfirmPass,
                        onTapObscure: () {
                          controller.obscureTextConfirmPass =
                              !controller.obscureTextConfirmPass;
                          controller.update();
                        },
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      sizedboxheight(5.h),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: 'Referral ID',
                              style: StyleUtility.ts14white400SoroFBF8FF
                                  .copyWith(
                                      fontSize: TextSizeUtility.textSize16.sp),
                              children: <TextSpan>[
                                TextSpan(
                                  text: ' (Optional)',
                                  style: StyleUtility.ts14white400SoroFBF8FF
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize16.sp),
                                ),
                              ],
                            ),
                          ),
                          sizedboxheight(6.h),
                          BlacktextField(
                            controller: controller.referralController,
                            hintText: "Enter referral code",
                            enabledBorderColor: ColorUtility.color202020,
                            focusedBorderColor: ColorUtility.color202020,
                            fillColor: ColorUtility.color202020,
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                          sizedboxheight(6.h),
                          Align(
                            alignment: Alignment.centerRight,
                            child: InkWell(
                              onTap: () async {
                                // Get.to(QrCodeSignUp());
                                await showQrCodeBotton(controller);
                              },
                              child: const GradientText(
                                "Scan",
                                gradient: LinearGradient(
                                    colors: ColorUtility.blueGradientColor),
                              ),
                            ),
                          ),
                        ],
                      ),
                      sizedboxheight(30.h),
                      RichText(
                        text: TextSpan(
                          text: 'Already have an account? ',
                          style: StyleUtility.ts14gery400Soro99999,
                          children: <TextSpan>[
                            TextSpan(
                                text: 'Login',
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    print('Tap Here onTap');
                                    Routes.loginScreen();
                                  },
                                style: const TextStyle(
                                    color: ColorUtility.color56E3FF,
                                    decoration: TextDecoration.underline,
                                    decorationColor: ColorUtility.color56E3FF)),
                          ],
                        ),
                      ),
                      sizedboxheight(15.h),
                      signupBtn(controller)
                    ],
                  ),
                ),
              ],
            ),
          ),
        )),
      ),
    ));
  }
}

Widget signupBtn(SignUpController controller) {
  return CustomButton(
    buttonText: "Continue",
    onTap: () {
      if (controller.formKey.currentState!.validate()) {
        if (controller.referralController.text.isEmpty) {
          showDialogForWithoutReferral(Get.context);
        }
        CommonMethod.hideKeyBoard(Get.context!);
      } else {
        CommonMethod.hideKeyBoard(Get.context!);
      }
    },
  );
}

Future<bool> showDialogForWithoutReferral(context) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        content: SizedBox(
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                    "Are you sure you want to register without referral?",
                    textAlign: TextAlign.center,
                    style: StyleUtility.ts14white400Soro),
              ),
            ],
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: <Widget>[
          Button(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            buttonName: 'Proceed',
            btnWidth: getWidth(0.23),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
          sizedboxWidth(10),
          Button(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            buttonName: "Cancel ",
            btnWidth: getWidth(0.23),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
        ],
      );
    },
  );

  return showPopUp ?? false;
}

showQrCodeBotton(SignUpController signupcontroller) {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  // final SignUpController signupcontroller = Get.find();
  return showModalBottomSheet(
      context: Get.context!,
      isDismissible: true,
      isScrollControlled: true,
      enableDrag: true,
      builder: (BuildContext context) {
        return Container(
            height: 400.h,
            decoration: BoxDecoration(
                color: ColorUtility.color0D0D0E,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.w),
                    topRight: Radius.circular(20.w))),
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              sizedboxheight(16.h),
              Expanded(
                flex: 2,
                child: QRView(
                    key: qrKey,
                    onQRViewCreated: (create) async {
                      signupcontroller.onQRViewCreated(create);
                      // Get.back();
                    }),
              ),
              Expanded(
                flex: 1,
                child: Obx(() {
                  return Center(
                    child: Text(
                      signupcontroller.qrCode.value.isEmpty
                          ? 'Scan a QR code'
                          : 'QR Code: ${signupcontroller.qrCode.value}',
                      style: StyleUtility.ts14white400Soro,
                    ),
                  );
                }),
              ),
            ]));
      });
}
