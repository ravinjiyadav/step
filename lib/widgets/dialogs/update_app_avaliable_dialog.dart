// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/custom_html_widget.dart';


Future<bool> showDialogForUpdateApp(
    String title, String text, String link) async {
  final showPopUp = await showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (BuildContext context) {
      return WillPopScope(
        onWillPop: () async => false,
        child: Dialog(
          backgroundColor: Colors.transparent, // Make Dialog background transparent
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: ColorUtility.gardientWarningBgColor, // Your gradient colors
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: ColorUtility.color565656)
            ),
            padding: EdgeInsets.all(20.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                Image.asset(ImageUtility.logo,
                height: 66.w,
                width: 66.w,),
                Padding(
                  padding: EdgeInsets.only(top: 15.h),
                  child: Text(
                    title,
                    style: StyleUtility.ts16white700SoroFBF8FF,
                  ),
                ),
                SizedBox(
                  height: 5.h,
                ),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: StyleUtility.ts14white400Soro,
                ),
                SizedBox(height: 34.h),
                deviceTypeIsIos()
                    ? Container()
                    : Button(
                  onPressed: () async {
                    AppLogger.logD('app link--->$link');
                    await launchUrlBrowser(link);
                  },
                  buttonName: AppStrings.buttonUpdateNow,
                 // btnWidth: getWidth(0.4),
                 // btnHeight: getHeight(0.045),
                 // btnfontsize: 12.sp,
                 // borderRadius: borderRadiuscircular(3.r),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );

  return showPopUp ?? false;
}



//

Future<bool> showDialogMaintenance(
    String title, String desc, VoidCallback onTap) async {
  final showPopUp = await showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (BuildContext context) {
      return WillPopScope(
        onWillPop: () async => false,
        child: Dialog(
          backgroundColor: Colors.transparent
         ,
          child: Container(
            padding: EdgeInsets.all(20.h),

            decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: ColorUtility.gardientWarningBgColor, // Your gradient colors
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: ColorUtility.color565656),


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
