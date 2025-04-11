import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';

class CommonDialogs {
  static Future<bool> connectWalletDialog(
      {required VoidCallback onConnect}) async {
    final showPopUp = await showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
          contentPadding: EdgeInsets.all(16.h),
          shape:
              RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          title: SizedBox(
            width: double.infinity,
            child: Text("Connect Wallet",
                textAlign: TextAlign.center,
                style: StyleUtility.ts16white700SoroFBF8FF
                    .copyWith(fontSize: TextSizeUtility.textSize16.sp)),
          ),
          content: SizedBox(
            width: double.infinity,
            child: Text(
             //   "⚠️ Warning: This is your final wallet address. Once saved, it cannot be changed. Please ensure it's correct before continuing.",
                "Final Wallet Address This can’t be changed later. Verify before saving.",
                textAlign: TextAlign.center,
                style: StyleUtility.ts14white400Soro),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            Button(
              onPressed: () async {
                Get.back();
                onConnect();
              },
              buttonName: AppStrings.buttonConnect,
              btnWidth: getWidth(0.23),
              btnHeight: getHeight(0.045),
              btnfontsize: 12.sp,
              borderRadius: borderRadiuscircular(3.r),
            ),
            sizedboxWidth(10),
            Button(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              buttonName: AppStrings.buttonCancel,
              btnWidth: getWidth(0.23),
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
}
