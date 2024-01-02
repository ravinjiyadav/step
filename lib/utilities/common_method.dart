import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';

class CommonMethod {
  static showSuccessToast({required String msg, bool isSuccess = true}) {
    Fluttertoast.cancel();
    Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: isSuccess ? Colors.green : Colors.red,
        textColor: Colors.white,
        fontSize: 16.0);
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

  static String getDateFromDateTimeNow(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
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
}

// import 'package:flutter/material.dart';

// class CommonMethod {

//   CommonMethod._();
//   static hideKeyBoard(BuildContext context) {
//     FocusScope.of(context).unfocus();
//   }


// }
