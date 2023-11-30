import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';

String apiPeramString(dynamic perm) {
  return (perm ?? '').toString();
}

int apiPeramInt(dynamic perm) {
  return (perm ?? -1);
}

num apiPeramNumber(dynamic perm) {
  return (num.tryParse(perm.toString()) ?? 0);
}

// api error dialog
showdialogApiError(String erroText, {String title = 'Error'}) {
  return showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        title: Text(
          title,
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
                child: Text(erroText,
                    textAlign: TextAlign.left,
                    style: StyleUtility.ts14white400Soro),
              ),
            ],
          ),
        ),
        actions: <Widget>[
          Button(
            onPressed: () {
              Get.back();
            },
            buttonName: 'Ok',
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

// api error dialog
showDialogExitAppForTime() {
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
          shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          title: Text(
            "Device time not correct.",
            style: StyleUtility.ts16white700SoroFBF8FF,
          ),
          content: SizedBox(
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

                Expanded(
                  child: Text("Your device time is not correct please correct it.",
                      textAlign: TextAlign.left,
                      style: StyleUtility.ts14white400Soro),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            Button(
              onPressed: () {
               SystemNavigator.pop();
              },
              buttonName: 'Ok',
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

