// ignore_for_file: avoid_print

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';

class PermissionHandlerCustom {
  static Future<bool> permissionCheck(Permission permissionCheck) async {

    if (Platform.isIOS && permissionCheck == Permission.camera) return true;
    var status = await permissionCheck.status;

    if (status.isGranted) {
      return true;
    } else {
      PermissionStatus reqStatus = await permissionCheck.request();

      if (reqStatus.isGranted) {
        return true;
      } else if (reqStatus.isDenied) {
        await showdialogOpenSetting(permissionCheck);
        return false;
      } else {
        await showdialogOpenSetting(permissionCheck);
        return false;
      }
    }
  }
}

//  open setting dialog
Future<bool> showdialogOpenSetting(Permission permissionCheck) async {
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
                    "We need to access ${getPermissionName(permissionCheck)} permission. Please allow manually",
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
            buttonName: AppStrings.buttonCancel,
            btnWidth: getWidth(0.25),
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
            buttonName: AppStrings.buttonContinue,
            btnWidth: getWidth(0.25),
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

String getPermissionName(Permission permissionCheck) {
  switch (permissionCheck) {
    case Permission.camera:
      return "Camera";
    case Permission.photos:
      return "Photos";
    case Permission.storage:
      return "Storage";
    case Permission.videos:
      return "Video";
  }
  return "";
}
