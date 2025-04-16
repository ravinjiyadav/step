import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_alert_dialog.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import '../screens/bottomNavigation/dashboard/dashboard_screen.dart';
import '../user_controller/user_controller.dart';
import '../widgets/buttons/button.dart';
import 'style_utility.dart';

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
                        // const CircularProgressIndicator(
                        //   valueColor: AlwaysStoppedAnimation<Color>(
                        //       ColorUtility.color5C65E1),
                        //   strokeWidth: 2.0,
                        // ),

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
    //     showDialog(
    //   context: Get.context!,
    //   builder: (BuildContext context) {
    //     return AlertDialog(
    //       backgroundColor: ColorUtility.bgColor,
    //       titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
    //       contentPadding: EdgeInsets.all(16.h),
    //       shape:
    //           RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
    //       content: SizedBox(
    //         width: double.infinity,
    //         child: Row(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           mainAxisAlignment: MainAxisAlignment.start,
    //           children: [
    //             Expanded(
    //               child: Text("Are you sure \n you want to logout?",
    //                   textAlign: TextAlign.center,
    //                   style: StyleUtility.ts14white400Soro),
    //             ),
    //           ],
    //         ),
    //       ),
    //       actionsAlignment: MainAxisAlignment.center,
    //       actions: <Widget>[
    //         Button(
    //           onPressed: () {
    //             Navigator.pop(context);
    //             final UserController userController = Get.find();
    //             userController.userLogout("Logout Successful",
    //                 isTostShow: false);
    //           },
    //           buttonName: AppStrings.buttonYes,
    //           btnWidth: getWidth(0.15),
    //           btnHeight: getHeight(0.045),
    //           btnfontsize: 12.sp,
    //           borderRadius: borderRadiuscircular(3.r),
    //         ),
    //         sizedboxWidth(10),
    //         Button(
    //           onPressed: () {
    //             Navigator.pop(context);
    //           },
    //           buttonName: AppStrings.buttonNo,
    //           btnWidth: getWidth(0.15),
    //           btnHeight: getHeight(0.045),
    //           btnfontsize: 12.sp,
    //           borderRadius: borderRadiuscircular(3.r),
    //         ),
    //       ],
    //     );
    //   },
    // );
  }

  static hideKeyBoard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  // static showSignUpReferralConfirm(
  //   VoidCallback onYesTab,
  //   BuildContext context,
  // ) async {
  //   final showPopUp = await showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         backgroundColor: ColorUtility.bgColor,
  //         titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
  //         contentPadding: EdgeInsets.all(16.h),
  //         shape:
  //             RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
  //         content: SizedBox(
  //           width: double.infinity,
  //           child: Row(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             mainAxisAlignment: MainAxisAlignment.start,
  //             children: [
  //               Expanded(
  //                 child: Text(
  //                     "Are you sure you want to register without a referral code?",
  //                     textAlign: TextAlign.center,
  //                     style: StyleUtility.ts14white400Soro),
  //               ),
  //             ],
  //           ),
  //         ),
  //         actionsAlignment: MainAxisAlignment.center,
  //         actions: <Widget>[
  //           CustomButton(
  //             buttonText: AppStrings.buttonYes,
  //             width: getWidth(0.2),
  //             height: 30.h,
  //             fontsize: 12.sp,
  //             borderRadius: 4.r,
  //             onTap: () {
  //               Navigator.of(context).pop(true);
  //               onYesTab.call();
  //             },
  //           ),
  //           SizedBox(width: 10.w),
  //           CustomButton(
  //             buttonText: AppStrings.buttonNo,
  //             width: getWidth(0.2),
  //             height: 30.h,
  //             fontsize: 12.sp,
  //             borderRadius: 4.r,
  //             onTap: () {
  //               Navigator.of(context).pop(false);
  //             },
  //           ),
  //         ],
  //       );
  //     },
  //   );

  //   return showPopUp ?? false;
  // }
}

BoxDecoration commonDecorationImageBg() {
  return const BoxDecoration(
      image: DecorationImage(
          image: AssetImage(ImageUtility.signUplatestBg), fit: BoxFit.cover));
}
