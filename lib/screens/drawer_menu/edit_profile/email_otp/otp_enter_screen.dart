import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import '../../../../../utilities/const_funtions.dart';
import '../../../../../utilities/image_utility.dart';
import '../../../../../utilities/text_size_utility.dart';
import '../../../../utilities/style_utility.dart';
import '../../../../widgets/no_data_found.dart';
import 'otp_enter_controller.dart';
import 'otp_enter_widget.dart';

class OtpEnterForVerifyScreen extends StatelessWidget {
  OtpEnterForVerifyScreen({super.key});
  final OtpEnterForEmailVerifyController controller = Get.find();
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
            SingleChildScrollView(
              child: SizedBox(
                height: heightwithoutAppbar(context),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: TextSizeUtility.scafoldPadding,
                      ),
                      width: getWidth(),
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        image: decorationAssetImage(ImageUtility.signupBg),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          sizedboxheight(20.h),
                          Text(
                            "OTP Verification",
                            textAlign: TextAlign.center,
                            style: StyleUtility.headerTextStyle.copyWith(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          sizedboxheight(20.h),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Obx(
                              () => Text(
                                "Enter code that we have sent to your email ${controller.emailEnterByUser.value}",
                                style: StyleUtility.ts16white400SoroFBF8FF
                                    .copyWith(fontSize: 15.sp),
                              ),
                            ),
                          ),
                          sizedboxheight(40.h),
                          enterOtpPinCodeFiledWidget(controller),
                          sizedboxheight(40.h),
                          verifyOtpEmailVerifyBtn(controller),
                          SizedBox(height: 40.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Obx(
              () => controller.isLoadingStack.value
                  ? circleProgressIndCustomDialogBehv()
                  : Container(),
            ),
          ],
        ),
      ),
    );
  }
}
