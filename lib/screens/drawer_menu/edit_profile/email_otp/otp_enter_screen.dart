import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../../utilities/const_funtions.dart';
import '../../../../../utilities/image_utility.dart';
import '../../../../../utilities/text_size_utility.dart';
import '../../../../utilities/style_utility.dart';
import '../../../../widgets/no_data_found.dart';
import '../../../auth/login_signup_ios_users/signup_ios/signup_ios_widgets.dart';
import 'otp_enter_controller.dart';
import 'otp_enter_widget.dart';

class OtpEnterForVerifyScreen extends StatelessWidget {
  OtpEnterForVerifyScreen({Key? key}) : super(key: key);
  final OtpEnterForEmailVerifyController controller = Get.find();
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          sizedboxheight(20),
                          Text(
                            "OTP Verification",
                            textAlign: TextAlign.center,
                            style: StyleUtility.headerTextStyle.copyWith(
                                fontSize: 20.sp, fontWeight: FontWeight.w600),
                          ),
                          sizedboxheight(20),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Obx(() => Text(
                                  "Enter code that we have sent to your email ${controller.emailEnterByUser.value}",
                                  style: StyleUtility.ts16white400SoroFBF8FF
                                      .copyWith(fontSize: 15.sp),
                                )),
                          ),
                          sizedboxheight(40),
                          enterOtpPinCodeFiledWidget(controller),
                          sizedboxheight(40),
                          verifyOtpEmailVerifyBtn(controller),
                          sizedboxheight(5),
                        //  resentOtpBtn(controller),
                          SizedBox(
                            height: 35.h,
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            Obx(() => controller.isLoadingStack.value
                ? circleProgressIndCustomDialogBehv()
                : Container())
          ],
        ),
      ),
    );
  }
}
