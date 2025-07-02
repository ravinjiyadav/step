// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/drawer_menu/drawer_menu_screen/drawer_menu_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/common_alert_dialog.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import '../utilities/color_utility.dart';
import '../utilities/const_funtions.dart';
import '../utilities/enum.dart';

showdialogApiError(
  String erroText, {
  String title = 'Error',
  bool isWarning = false,
}) {
  return showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        title: Text(
          isWarning ? 'Information' : title,
          style: StyleUtility.ts16white700SoroFBF8FF,
        ),
        content: SizedBox(
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(
                title == 'Error' ? Icons.error_outline : Icons.check,
                color: title == 'Error' ? Colors.red : Colors.green,
                size: 24.h,
              ),
              sizedboxWidth(5.0),
              Expanded(
                child: Text(
                  erroText,
                  textAlign: TextAlign.left,
                  style: StyleUtility.ts14white400Soro,
                ),
              ),
            ],
          ),
        ),
        actions: <Widget>[
          Button(
            onPressed: () {
              Get.back();
            },
            buttonName: AppStrings.buttonOk,
            btnWidth: getWidth(0.15),
            btnHeight: getHeight(0.05),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
        ],
      );
    },
  );
}

// deleteAccount
Future<bool> showdialogDeleteAccount() async {
  final showPopUp = await CommonAlertDialog.showDialogCommonWithBoolValue(
    "Are you sure \n you want to delete this account?",
    AppStrings.buttonYes,
    AppStrings.buttonNo,
    () {
      Navigator.of(Get.context!).pop(true);
    },
  );

  return showPopUp ?? false;
}

// confimation dialog
Future<bool> showdialogDeleteAccount2(
  String title,
  String text,
  DialogType dialogType,
) async {
  final showPopUp = await CommonAlertDialog.showDialogCommonWithBoolValue(
    text,
    AppStrings.buttonProceed,
    AppStrings.buttonCancel,
    () {
      Navigator.of(Get.context!).pop(true);
    },
  );

  return showPopUp ?? false;
}

// api error dialog
showDialogExitAppForTime({required String title, required String description}) {
  return showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (BuildContext context) {
      return WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
          contentPadding: EdgeInsets.all(16.h),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadiuscircular(8.r),
          ),
          title: Text(
            // "Device time not correct.",
            title,
            style: StyleUtility.ts16white700SoroFBF8FF,
          ),
          content: SizedBox(
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    description,
                    textAlign: TextAlign.left,
                    style: StyleUtility.ts14white400Soro,
                  ),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            Button(
              onPressed: () {
                SystemNavigator.pop();
              },
              buttonName: AppStrings.buttonOk,
              btnWidth: getWidth(0.15),
              btnHeight: getHeight(0.05),
              btnfontsize: 12.sp,
              borderRadius: borderRadiuscircular(3.r),
            ),
          ],
        ),
      );
    },
  );
}

showDialogForFreeSignup(String title, description) {
  return showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (BuildContext context) {
      return WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
          contentPadding: EdgeInsets.all(16.h),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadiuscircular(8.r),
          ),
          actionsAlignment: MainAxisAlignment.center,
          title: Column(
            children: [
              Container(
                height: 50.h,
                width: 50.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: Icon(
                  Icons.check,
                  size: 40.w,
                  weight: 10.w,
                  color: Colors.green,
                ),
              ),
              sizedboxheight(10.h),
              Text(
                title,
                style: StyleUtility.ts16white700SoroFBF8FF,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          content: SizedBox(
            width: double.infinity,
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: StyleUtility.ts14white400Soro,
            ),
          ),
          actions: <Widget>[
            Button(
              onPressed: () {
                Get.offAllNamed(RouteName.loginScreen);
              },
              buttonName: AppStrings.buttonOk,
              btnWidth: getWidth(0.15),
              btnHeight: getHeight(0.05),
              btnfontsize: 12.sp,
              borderRadius: borderRadiuscircular(3.r),
            ),
          ],
        ),
      );
    },
  );
}

// deleteAccount
Future<bool> showdialogForRedirectingAppStorePlayStore(
  DrawerMenuController controller,
) async {
  final showPopUp = await CommonAlertDialog.showDialogCommonWithBoolValue(
    Platform.isAndroid
        ? "We're redirecting you to the Google Play Store to share your feedback."
        : "We're redirecting you to the App Store to share your feedback.",
    AppStrings.buttonYes,
    AppStrings.buttonNo,
    () {
      controller.openStoreListing();
      Get.back();
    },
  );

  return showPopUp ?? false;
}
