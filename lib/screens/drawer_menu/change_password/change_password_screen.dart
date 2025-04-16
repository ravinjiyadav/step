import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import '../../../../utilities/const_funtions.dart';
import '../../../../utilities/text_size_utility.dart';
import '../../../../widgets/appbars/common_appbar.dart';
import '../../../../widgets/no_data_found.dart';
import 'change_password_controller.dart';
import 'change_password_widgets.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({Key? key}) : super(key: key);
  final ChangePasswordController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
        appBar: appbarOnlyTitleCenter("Change Password",
            centerTitle: false, isBackBtnShow: true),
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
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        // image: decorationAssetImage(ImageUtility.signupBg)
                      ),
                      child: Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // sizedboxheight(20),
                            loginHeaderTextChangePassword(),
                            sizedboxheight(40.h),
                            passwordTextFieldChangePassword(controller),
                            sizedboxheight(5.h),
                            Text(
                              "The password should contain 1 Special character, 1 Uppercase Letter, at least 8 characters, at least 1 number",
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                      color: ColorUtility.colorE8E8E8
                                          .withValues(alpha: 0.7)),
                            ),
                            sizedboxheight(16),
                            cnfPasswordTextFieldChangePassword(controller),
                            sizedboxheight(22),
                            connectWalletBtnChangePassword(context, controller),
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
