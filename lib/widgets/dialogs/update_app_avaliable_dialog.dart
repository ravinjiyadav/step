// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/custom_html_widget.dart';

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
            backgroundColor: ColorUtility.bgColor .withValues(alpha:0.1),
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
                        AppLogger.logD('app link--->$link');
                        await launchUrlBrowser(link);
                      },
                      buttonName: AppStrings.buttonConfirm,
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
//
// Future<bool> showDialogMaintenanceOld(String msg, VoidCallback onTap) async {
//   final showPopUp = await showDialog(
//     barrierDismissible: false,
//     context: Get.context!,
//     builder: (BuildContext context) {
//       return WillPopScope(
//           onWillPop: () {
//             return Future(() => false);
//           },
//           child: AlertDialog(
//             backgroundColor: ColorUtility.bgColor .withValues(alpha:0.1),
//             titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
//             contentPadding: EdgeInsets.all(16.h),
//             shape:
//             RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
//             title: Text(
//               "Alert",
//               style: StyleUtility.ts16white700SoroFBF8FF,
//             ),
//             content: SizedBox(
//               width: double.infinity,
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Expanded(
//                     child: Text(msg,
//                         textAlign: TextAlign.center,
//                         style: StyleUtility.ts14white400Soro),
//                   ),
//                 ],
//               ),
//             ),
//             actionsAlignment: MainAxisAlignment.center,
//             actions: <Widget>[
//               Button(
//                 onPressed: () async {
//                   Navigator.pop(context);
//                   onTap();
//                 },
//                 buttonName: 'Ok',
//                 btnWidth: getWidth(0.4),
//                 btnHeight: getHeight(0.045),
//                 btnfontsize: 12.sp,
//                 borderRadius: borderRadiuscircular(3.r),
//               ),
//             ],
//           ));
//     },
//   );
//
//   return showPopUp ?? false;
// }

Future<bool> showDialogMaintenance(
    String title, String desc, VoidCallback onTap) async {
  final showPopUp = await showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (BuildContext context) {
      return WillPopScope(
        onWillPop: () async => false,
        child: Dialog(
          backgroundColor: ColorUtility.bgColor .withValues(alpha:0.1),
          shape:
              RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          child: Container(
            padding: EdgeInsets.all(16.h),
            decoration: BoxDecoration(
              color: ColorUtility.bgColor .withValues(alpha:0.1),
              // Adjust background color
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                // Makes the dialog adapt to content size
                children: [
                  // title
                  CustomHtmlWidget(
                    data: title,
                  ),

                  // Description
                  CustomHtmlWidget(
                    data: desc,
                  ),

                  SizedBox(height: 16.h),
                  // Spacing before the action buttons

                  // Action buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Button(
                        onPressed: () {
                          Navigator.pop(context);
                          onTap();
                        },
                        buttonName:AppStrings.buttonOk,
                        btnWidth: getWidth(0.4),
                        btnHeight: getHeight(0.045),
                        btnfontsize: 12.sp,
                        borderRadius: borderRadiuscircular(3.r),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );

  return showPopUp ?? false;
}
