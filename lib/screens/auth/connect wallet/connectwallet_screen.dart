// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/connect%20wallet/connectwallet_controller.dart';
import 'package:step_app/screens/auth/connect%20wallet/connectwallet_widgets.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

class ConnectWalletScreen extends StatelessWidget with LoginScreenWidgets {
  ConnectWalletScreen({super.key});

  final ConnectWalletController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: MediaQuery.of(context).size.width,
      height: double.infinity,
      // height: getHeight(),
      decoration: BoxDecoration(
          image: decorationAssetImage(ImageUtility.splashBgImage)),
      child: SafeArea(
        child: Stack(
          children: [
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    logoContentLogin(),
                    SizedBox(height: 100.h),
                    walletSignupBtn(controller),
                    SizedBox(
                      height: 76.h,
                    ),
                    checkboxTermsPolicyWidget(controller),
                    SizedBox(
                      height: 30.h,
                    ),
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
    ));
  }
}
