import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../utilities/const_funtions.dart';
import '../../../../../utilities/image_utility.dart';
import '../../../../../utilities/text_size_utility.dart';
import '../../../../utilities/style_utility.dart';
import '../../../auth/login_signup_ios_users/signup_ios/signup_ios_widgets.dart';
import 'email_enter_controller.dart';
import 'email_enter_widget.dart';

class EmailEnterForVerifyScreen extends StatelessWidget {
  EmailEnterForVerifyScreen({Key? key}) : super(key: key);
  final EmailEnterForVerifyController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
        appBar: backBtnAppbar(),
        body: SingleChildScrollView(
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
                        Text(
                          "Email Verification",
                          textAlign: TextAlign.center,
                          style: StyleUtility.headerTextStyle.copyWith(
                              fontSize: 20.sp, fontWeight: FontWeight.w600),
                        ),
                        // sizedboxheight(20),
                        // Align(
                        //   alignment: Alignment.centerLeft,
                        //   child: Text(
                        //     "Enter your Email",
                        //     style: StyleUtility.ts16white400SoroFBF8FF
                        //         .copyWith(fontSize: 15.sp),
                        //   ),
                        // ),
                        sizedboxheight(20),
                        emailFieldEmailVerify(controller),
                        sizedboxheight(40),
                        sendOtpEmailVerifyBtn(controller),
                        sizedboxheight(20),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
