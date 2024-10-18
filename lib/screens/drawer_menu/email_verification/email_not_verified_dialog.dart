// deleteAccount
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/const_funtions.dart';

import '../../../utilities/color_utility.dart';
import '../../../utilities/style_utility.dart';
import '../../../widgets/buttons/button.dart';

Future<bool> showdialogEmailNotVerified() async {
  final showPopUp = await showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        content: SizedBox(
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                    "Email Verification Required\nPlease verify your email address to continue.\nImportant: Once your email is verified, it cannot be changed later.\nThank you for your cooperation!",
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
            btnWidth: getWidth(0.2),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
          sizedboxWidth(10),
          Button(
            onPressed: () {
              Navigator.of(context).pop(true);
              Routes.editProfileScreen();
            },
            buttonName: 'Verify',
            btnWidth: getWidth(0.2),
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
