import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

import '../screens/bottomNavigation/dashboard/dashboard_screen.dart';
import '../user_controller/user_controller.dart';
import '../widgets/buttons/button.dart';
import 'style_utility.dart';

class CommonMethod {


  static showSuccessToast({required String msg, bool isSuccess = true}) {
    // Fluttertoast.cancel();
    // Fluttertoast.showToast(
    //     msg: msg,
    //     toastLength: Toast.LENGTH_LONG,
    //     // gravity: ToastGravity.CENTER,
    //     gravity: ToastGravity.TOP,
    //     timeInSecForIosWeb: 1,
    //     backgroundColor: isSuccess ? Colors.green : Colors.red,
    //     textColor: Colors.white,
    //     fontSize: 16.0);

    // Flushbar(
    //   message:
    //   msg,
    //   titleSize: 18,
    //   // messageSize: 16,
    //   duration: Duration(seconds: 3),
    //   flushbarPosition: FlushbarPosition.TOP,
    //   backgroundColor: isSuccess ? Colors.green : Colors.red,
    //   borderRadius: BorderRadius.circular(10.r),
    //   margin: EdgeInsets.symmetric(horizontal: 16.w,vertical: 10.h),
    //   icon: Icon(
    //     Icons.info_outline,
    //     color: Colors.white,
    //   ),
    // ).show(Get.context!);

    // final snackBar = SnackBar(
    //   content: Text(
    //     msg,
    //     style: TextStyle(color: Colors.white, fontSize: 16),
    //   ),
    //   backgroundColor: isSuccess ? Colors.green : Colors.red,
    //   duration: Duration(seconds: 3), // Duration the snackbar will be visible
    // );

    final snackBar = SnackBar(
      content: Text(
        msg,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
      backgroundColor: isSuccess ? Colors.green : Colors.red,
      duration: Duration(seconds: 3),
      behavior: SnackBarBehavior.floating, // Makes the SnackBar float above other widgets
      margin: EdgeInsets.only(
        bottom: 30.0,    // Margin from the bottom
        left: 20.0,      // Margin from the left
        right: 20.0,     // Margin from the right
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10), // Optional: Rounded corners
      ),
    );

   // ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
    ScaffoldMessenger.of(Get.context!).clearSnackBars();
    ScaffoldMessenger.of(Get.context!).showSnackBar(snackBar);



  }




  static showErrorMsg({required String msg}) {


    final snackBar = SnackBar(
      content: Text(
        msg,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
      backgroundColor: Colors.red,
      duration: Duration(seconds: 3),
      behavior: SnackBarBehavior.floating, // Makes the SnackBar float above other widgets
      // margin: EdgeInsets.only(
      //   bottom: 30.0,    // Margin from the bottom
      //   left: 20.0,      // Margin from the left
      //   right: 20.0,     // Margin from the right
      // ),
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.circular(10), // Optional: Rounded corners
      // ),
    );
   // ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
    ScaffoldMessenger.of(Get.context!).clearSnackBars();
    ScaffoldMessenger.of(Get.context!).showSnackBar(snackBar);


  }

  //Show loading dialog
  static showLoadingDialog(BuildContext ctx, {String? text}) {
    showDialog(
      barrierDismissible: false,
      context: ctx,
      builder: (BuildContext context) {
        return Dialog(
            backgroundColor: Colors.transparent,
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.70,
              height: MediaQuery.of(context).size.height * 0.2,
              child: Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                            ColorUtility.color5C65E1),
                        strokeWidth: 2.0,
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
            ));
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
      printDebugCustom('Running on ${androidInfo.model}'); // e.g. "Moto G (4)"
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceName = iosInfo.utsname.machine;
      printDebugCustom(
          'Running on ${iosInfo.utsname.machine}'); // e.g. "iPod7,1"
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
    } catch(e) {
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
        CommonMethod.showSuccessToast(msg: msg, isSuccess: false);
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
    await showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
          contentPadding: EdgeInsets.all(16.h),
          shape:
              RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          content: SizedBox(
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Text("Are you sure \n you want to logout?",
                      textAlign: TextAlign.center,
                      style: StyleUtility.ts14white400Soro),
                ),
              ],
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            Button(
              onPressed: () {
                Navigator.pop(context);
                final UserController userController = Get.find();
                userController.userLogout("Logout Successful",
                    isTostShow: false);
              },
              buttonName: 'Yes',
              btnWidth: getWidth(0.15),
              btnHeight: getHeight(0.045),
              btnfontsize: 12.sp,
              borderRadius: borderRadiuscircular(3.r),
            ),
            sizedboxWidth(10),
            Button(
              onPressed: () {
                Navigator.pop(context);
              },
              buttonName: 'No',
              btnWidth: getWidth(0.15),
              btnHeight: getHeight(0.045),
              btnfontsize: 12.sp,
              borderRadius: borderRadiuscircular(3.r),
            ),
          ],
        );
      },
    );
  }

  static hideKeyBoard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  // static showErrorSnackBar(BuildContext context, String message) {
  //   ScaffoldMessenger.of(context).clearSnackBars();
  //   return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  //     duration: const Duration(seconds: 3),
  //     backgroundColor: Colors.red,
  //     content: Text(
  //       message,
  //     ),
  //   ));
  // }

  static showSignUpReferralConfirm(
    VoidCallback onYesTab,
    BuildContext context,
  ) async {
    final showPopUp = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
          contentPadding: EdgeInsets.all(16.h),
          shape:
              RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          content: SizedBox(
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                      "Are you sure you want to register without a referral code?",
                      textAlign: TextAlign.center,
                      style: StyleUtility.ts14white400Soro),
                ),
              ],
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            CustomButton(
              buttonText: "Yes",
              width: getWidth(0.2),
              height: 30.h,
              fontsize: 12.sp,
              borderRadius: 4.r,
              onTap: () {
                Navigator.of(context).pop(true);

                onYesTab.call();
              },
            ),
            SizedBox(width: 10.w),
            CustomButton(
              buttonText: "No",
              width: getWidth(0.2),
              height: 30.h,
              fontsize: 12.sp,
              borderRadius: 4.r,
              onTap: () {
                Navigator.of(context).pop(false);
              },
            ),
          ],
        );
      },
    );

    return showPopUp ?? false;
  }






}

BoxDecoration commonDecorationImageBg() {
  return const BoxDecoration(
      image: DecorationImage(
          image: AssetImage(ImageUtility.signUplatestBg), fit: BoxFit.cover));
}

// import 'package:flutter/material.dart';

// class CommonMethod {

//   CommonMethod._();
//   static hideKeyBoard(BuildContext context) {
//     FocusScope.of(context).unfocus();
//   }

// }
