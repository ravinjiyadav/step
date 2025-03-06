// deleteAccount
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/app_strings.dart';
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
         contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        content: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [

              SizedBox(
                height: 25.h,
              ),
              Text(
                  "Email Verification Required.Please verify your email address to continue.\nImportant: Once your email is verified, it cannot be changed later.Thank you for your cooperation!",
                  textAlign: TextAlign.center,
                  style: StyleUtility.ts14white400Soro),

              SizedBox(
                height: 25.h,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Button(
                    onPressed: () {
                      Navigator.of(context).pop(true);
                      Routes.editProfileScreen();
                    },
                    buttonName:  AppStrings.buttonVerify,
                    btnWidth: getWidth(0.2),
                    btnHeight: getHeight(0.045),
                    btnfontsize: 12.sp,
                    borderRadius: borderRadiuscircular(3.r),
                  ),
                  SizedBox(
                    width: 15.w,
                  ),
                  Button(
                    onPressed: () {
                      Navigator.of(context).pop(false);
                    },
                    buttonName:  AppStrings.buttonCancel,
                    btnWidth: getWidth(0.2),
                    btnHeight: getHeight(0.045),
                    btnfontsize: 12.sp,
                    borderRadius: borderRadiuscircular(3.r),
                  ),




                ],
              ),

              SizedBox(
                height: 25.h,
              ),
            ],
          ),
        ),
      );
    },
  );

  return showPopUp ?? false;
}

Future<bool> showDialogPhoneNotVerified() async {
  final showPopUp = await showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        content: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [

              SizedBox(
                height: 25.h,
              ),
              Text(
                  "Whatsapp Number Verification Required.Please verify your whatsapp number to continue.\nImportant: Once your whatsapp number is verified, it cannot be changed later.Thank you for your cooperation!",
                  textAlign: TextAlign.center,
                  style: StyleUtility.ts14white400Soro),

              SizedBox(
                height: 25.h,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Button(
                    onPressed: () {
                      Navigator.of(context).pop(true);
                      Routes.editProfileScreen();
                    },
                    buttonName:  AppStrings.buttonVerify,
                    btnWidth: getWidth(0.2),
                    btnHeight: getHeight(0.045),
                    btnfontsize: 12.sp,
                    borderRadius: borderRadiuscircular(3.r),
                  ),
                  SizedBox(
                    width: 15.w,
                  ),
                  Button(
                    onPressed: () {
                      Navigator.of(context).pop(false);
                    },
                    buttonName:  AppStrings.buttonCancel,
                    btnWidth: getWidth(0.2),
                    btnHeight: getHeight(0.045),
                    btnfontsize: 12.sp,
                    borderRadius: borderRadiuscircular(3.r),
                  ),




                ],
              ),

              SizedBox(
                height: 25.h,
              ),
            ],
          ),
        ),
      );
    },
  );

  return showPopUp ?? false;
}


