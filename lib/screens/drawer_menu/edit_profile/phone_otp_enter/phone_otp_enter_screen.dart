import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/phone_otp_enter/phone_otp_enter_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/phone_otp_enter/phone_otp_enter_widget.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/no_data_found.dart';

class PhoneNoOtpEnterScreen extends StatelessWidget {
  PhoneNoOtpEnterScreen({Key? key}) : super(key: key);

  final PhoneNoOtpEnterController controller = Get.find();
  final EditProfileController editProfilecontroller =
      Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
        appBar: onlyBackBtnappbar(),
        body: Stack(
          children: [
            FooterGifWidget(),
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
                      // decoration: BoxDecoration(
                      //     borderRadius: BorderRadius.circular(16.r),
                      //     image: decorationAssetImage(ImageUtility.signupBg)),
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
                                  "Enter code that we have sent to your whatsapp number ${editProfilecontroller.phoneOTPDataModel.value.data![0].countryCode}${editProfilecontroller.phoneOTPDataModel.value.data![0].phone}",
                                  style: StyleUtility.ts16white400SoroFBF8FF
                                      .copyWith(fontSize: 15.sp),
                                )),
                          ),
                          sizedboxheight(40),
                          enterOtpPhonePinCodeFiledWidget(controller),
                          sizedboxheight(40),
                          verifyOtpPhoneNoVerifyBtn(controller),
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
