// ignore_for_file: deprecated_member_use

import 'dart:convert';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/common_alert_dialog.dart';
import 'package:step_app/utilities/image_utility.dart';
import '../screens/bottomNavigation/dashboard/dashboard_screen.dart';
import '../user_controller/user_controller.dart';

class CommonMethod {
  //Show loading dialog
  static showLoadingDialog(BuildContext ctx, {String? text}) {
    return showDialog(
      barrierDismissible: false,
      context: ctx,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Dialog(
              backgroundColor: Colors.transparent,
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.70,
                height: MediaQuery.of(context).size.height * 0.2,
                child: Center(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        CircularProgressIndicator(
                          color: Colors.purpleAccent,
                          strokeWidth: 3.r,
                        ),
                        text != null
                            ? Container(
                                margin: const EdgeInsets.only(top: 10),
                                child: Text(
                                  text,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16),
                                ),
                              )
                            : const SizedBox(
                                width: 0,
                                height: 0,
                              )
                      ]),
                ),
              )),
        );
      },
    );
  }

  //ry
  static String getDateFromDateTimeNow(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static String getDateAndTime(String apiDateTime) {
    if (apiDateTime == "") return "";
    DateTime utcDateTime = DateTime.parse(apiDateTime);

    // Convert to local time
    DateTime localDateTime = utcDateTime.toLocal();

    // Format the local date and time
    String formattedDateTime =
        DateFormat('yyyy-MM-dd, hh:mm a').format(localDateTime);

    return formattedDateTime;
  }

  static String getDate(DateTime date) {
    return DateFormat('d MMMM yyyy').format(date);
  }

  static int getEpochTime(DateTime date) {
    DateTime dateTime = DateTime.now();

    double time = dateTime.toUtc().millisecondsSinceEpoch / 1000;
    int epochTime = time.toInt();
    return epochTime;
  }

  static Future<String> getDeviceName() async {
    String deviceName = "";
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      // Android-specific code

      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceName = androidInfo.model;
      AppLogger.logD('Running on ${androidInfo.model}'); // e.g. "Moto G (4)"
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceName = iosInfo.utsname.machine;
      AppLogger.logD('Running on ${iosInfo.utsname.machine}'); // e.g. "iPod7,1"
      // iOS-specific code
    }

    return deviceName;
  }

  static Future<String> getUniqueDeviceId() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        return androidInfo.id; // Secure ANDROID_ID
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        return iosInfo.identifierForVendor ?? ""; // Unique per vendor
      }
    } catch (e) {
      return "";
    }
    return "";
  }


  static logoutApp(BuildContext context,
      {bool isLogoutDialogShow = true}) async {
    if (dashBoardScreenProviderGlobal.walkId != 0) {
      CommonMethod.showLoadingDialog(context, text: "Syncing...please wait.");
      dashBoardScreenProviderGlobal.sendDataAfter6HourApi(onFailure: (msg) {
        Navigator.pop(context);
        // CommonMethod.showSuccessToast(msg: msg, isSuccess: false);
        AppNotifier.showErrorSnackBar(message: msg);
      }, onSuccess: (msg) {
        Navigator.pop(context);
        if (isLogoutDialogShow) {
          _showDialogForLogout();
        } else {
          final UserController userController = Get.find();
          userController.userLogout("", isTostShow: false);
        }
      });
    } else {
      if (isLogoutDialogShow) {
        _showDialogForLogout();
      } else {
        final UserController userController = Get.find();
        userController.userLogout("", isTostShow: false);
      }
    }
  }

  static Future<void> _showDialogForLogout() async {
    CommonAlertDialog.showDialogCommonWithBoolValue(
      "Are you sure \n you want to logout?",
      AppStrings.buttonYes,
      AppStrings.buttonNo,
      () {
        Navigator.pop(Get.context!);
        final UserController userController = Get.find();
        userController.userLogout("Logout Successful", isTostShow: false);
      },
    );
  }

  static hideKeyBoard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }




  /// device info
  static bool deviceTypeIsIos() {
    return Platform.isIOS ? true : false;
  }



}

BoxDecoration commonDecorationImageBg() {
  return const BoxDecoration(
      image: DecorationImage(
          image: AssetImage(ImageUtility.signUplatestBg), fit: BoxFit.cover));
}
