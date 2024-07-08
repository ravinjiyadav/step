import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/auth/ios_login_signup_screen/signup_ios/signup_ios_controller.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'signup_ios_widgets.dart';

class SignUpIosScreen extends StatelessWidget {
  SignUpIosScreen({Key? key}) : super(key: key);
  final SignUpIosController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
        appBar: backBtnAppbar(),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: SizedBox(
                height: heightwithoutAppbar(context),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      sizedboxheight(20),
                      Container(
                        margin: EdgeInsets.symmetric(
                            horizontal: TextSizeUtility.scafoldPadding),
                        width: getWidth(),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.r),
                            image: decorationAssetImage(ImageUtility.signupBg)),
                        child: Form(
                          key: controller.signupformKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              sizedboxheight(20),
                              signupHeaderTextSignupEmail(),
                              sizedboxheight(20),
                              emailTextFieldSignupSignupEmail(controller),
                              sizedboxheight(16),
                              walletTextFieldSignupEmail(controller),
                              sizedboxheight(16),
                              passwordTextFieldSignUp(controller),
                              sizedboxheight(16),
                              cnfPasswordTextFieldSignUp(controller),
                              sizedboxheight(22),
                              referralIdTextFieldSignupEmail(controller),
                              sizedboxheight(35),
                              connectWalletBtnSignupEmail(controller),
                              sizedboxheight(20),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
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
