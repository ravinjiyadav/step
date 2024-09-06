import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';

// update avilabe dilaog
Future<bool> showdialogUpdateAppAvilable(
    String title, String text, String link) async {
  final showPopUp = await showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (BuildContext context) {
      return WillPopScope(
          onWillPop: () {
            return Future(() => false);
          },
          child: AlertDialog(
            backgroundColor: ColorUtility.bgColor.withOpacity(0.1),
            titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
            contentPadding: EdgeInsets.all(16.h),
            shape:
                RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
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
                  Expanded(
                    child: Text(text,
                        textAlign: TextAlign.center,
                        style: StyleUtility.ts14white400Soro),
                  ),
                ],
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: <Widget>[
              deviceTypeIsIos()
                  ? Container()
                  : Button(
                      onPressed: () async {
                        // Navigator.of(context).pop(true);
                        printDebugCustom('app link--->$link');
                        await launchUrlBrowser(link);
                      },
                      buttonName: 'Confirm',
                      btnWidth: getWidth(0.4),
                      btnHeight: getHeight(0.045),
                      btnfontsize: 12.sp,
                      borderRadius: borderRadiuscircular(3.r),
                    ),
              // sizedboxWidth(10),
              // Button(
              //   onPressed: () {
              //     Navigator.of(context).pop(false);
              //   },
              //   buttonName: 'No',
              //   btnWidth: getWidth(0.15),
              //   btnHeight: getHeight(0.045),
              //   btnfontsize: 12.sp,
              //   borderRadius: borderRadiuscircular(3.r),
              // ),
            ],
          ));
    },
  );

  return showPopUp ?? false;
}


Future<bool> showDialogMaintenance(
    String msg,VoidCallback onTap) async {
  final showPopUp = await showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (BuildContext context) {
      return WillPopScope(
          onWillPop: () {
            return Future(() => false);
          },
          child: AlertDialog(
            backgroundColor: ColorUtility.bgColor.withOpacity(0.1),
            titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
            contentPadding: EdgeInsets.all(16.h),
            shape:
            RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
            title: Text(
              "Alert",
              style: StyleUtility.ts16white700SoroFBF8FF,
            ),
            content: SizedBox(
              width: double.infinity,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(msg,
                        textAlign: TextAlign.center,
                        style: StyleUtility.ts14white400Soro),
                  ),
                ],
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: <Widget>[
              Button(
                onPressed: () async {
                  Navigator.pop(context);
                  onTap();
                },
                buttonName: 'Ok',
                btnWidth: getWidth(0.4),
                btnHeight: getHeight(0.045),
                btnfontsize: 12.sp,
                borderRadius: borderRadiuscircular(3.r),
              ),
            ],
          ));
    },
  );

  return showPopUp ?? false;
}
