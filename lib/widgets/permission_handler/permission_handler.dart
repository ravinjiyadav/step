import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';

class PermissionHandlerCustom {
  requestCameraPermission() async {
    // Request camera permission
    var status = await Permission.camera.request();

    // Check if permission is granted
    if (status.isGranted) {
      print("Camera permission granted");
    } else if (status.isDenied) {
      print("Camera permission denied");
    } else if (status.isPermanentlyDenied) {
      print("Camera permission permanently denied");
      // Open app settings to enable permission manually
      openAppSettings();
    }
  }

  static Future<bool> permissionCheck(Permission permissionCheck) async {
    var status = await permissionCheck.status;
    // PermissionStatus status = await permissionCheck.request();

    if (status.isGranted) {
      await permissionCheck.request();

      return true;
    } else {
      PermissionStatus reqStatus = await permissionCheck.request();

      if (status.isGranted) {
        print("reqStatus $reqStatus");
        return true;
      } else if (reqStatus.isDenied) {
        print("reqStatus $reqStatus");

        return false;
      } else {
        print("reqStatus $reqStatus");

        await showdialogOpenSetting();
        return false;
      }
    }
  }
}

//  open setting dialog
Future<bool> showdialogOpenSetting() async {
  final showPopUp = await showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        title: Text(
          "Open Setting",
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
                    "We need to access camera and storage permission. Please allow manually",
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
              Navigator.of(context).pop(false);
            },
            buttonName: 'Cancel',
            btnWidth: getWidth(0.15),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
          sizedboxWidth(10),
          Button(
            onPressed: () async {
              openAppSettings();
              Navigator.of(context).pop(false);
            },
            buttonName: 'Continue',
            btnWidth: getWidth(0.15),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
        ],
      );
    },
  );

  return showPopUp ?? false;
}
