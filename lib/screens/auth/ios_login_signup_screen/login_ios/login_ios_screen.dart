import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../utilities/const_funtions.dart';
import '../../../../utilities/image_utility.dart';
import '../../../../utilities/text_size_utility.dart';
import '../../../../widgets/no_data_found.dart';
import '../signup_ios/signup_ios_widgets.dart';
import 'login_ios_controller.dart';
import 'login_ios_widgets.dart';

class LoginIosScreen extends StatelessWidget {
  LoginIosScreen({Key? key}) : super(key: key);
  final LoginIosController controller = Get.find();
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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: TextSizeUtility.scafoldPadding),
                      width: getWidth(),
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          image: decorationAssetImage(ImageUtility.signupBg)),
                      child: Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            sizedboxheight(20),
                            loginHeaderText(),
                            sizedboxheight(20),
                            emailTextFieldLogin(controller),
                            sizedboxheight(22),
                            passwordTextFieldLoginEmail(controller),
                            sizedboxheight(20),
                            loginBtn(controller),
                            sizedboxheight(22),
                            newUserRegister(),
                            sizedboxheight(10),
                            forgotpasswordBtn(),
                            sizedboxheight(20),
                          ],
                        ),
                      ),
                    )
                  ],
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
