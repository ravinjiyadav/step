import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/auth/login_signup_android_user/signup_android/signup_android_controller.dart';
import 'package:step_app/screens/auth/login_signup_android_user/signup_android/signup_android_widgets.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

class SignUpAndroidScreen extends StatelessWidget {
  SignUpAndroidScreen({Key? key}) : super(key: key);
  final SignUpAndoridController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
        appBar: AppBar(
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
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  sizedboxGetheight(0.05),
                  Container(
                    margin: EdgeInsets.symmetric(
                        horizontal: TextSizeUtility.scafoldPadding),
                    width: getWidth(),
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        image: decorationAssetImage(ImageUtility.signupBg)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        sizedboxheight(20),
                        signupHeaderText(),
                        sizedboxheight(20),
                        pleaseConnectWithMetamaskBtn(controller),
                        Form(
                            key: controller.signupformKey,
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  sizedboxheight(20),

                                  emailTextFieldSignup(controller),
                                  // sizedboxheight(16),
                                  // passwordTextFieldSignUp(controller),
                                  // sizedboxheight(16),
                                  // cnfPasswordTextFieldSignUp(controller),
                                  sizedboxheight(22),
                                  connectedWalletTextFieldSignup(controller),
                                  sizedboxheight(22),
                                  referralIdTextFieldSignUp(controller),
                                  sizedboxheight(35),
                                  connectWalletBtnSignup(controller),
                                  sizedboxheight(20),
                                ],
                              ),
                            ))
                      ],
                    ),
                  )
                ],
              ),
            ),
            Obx(() => controller.isLoading.value
                ? circleProgressIndCustomDialogBehv()
                : Container())
          ],
        ),
      ),
    );
  }


}
