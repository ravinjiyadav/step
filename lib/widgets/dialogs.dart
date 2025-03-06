// home exist
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

Future<bool> onWillPopExistApp(context) async {
  final showPopUp = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
            elevation: 0,
            backgroundColor: ColorUtility.bgColor,
            insetPadding: const EdgeInsets.all(0),
            shape: RoundedRectangleBorder(
                borderRadius: borderRadiuscircular(10.r)),
            // title: Text(
            //   'Are you sure?',
            //   textAlign: TextAlign.center,
            //   style: StyleUtility.ts16white700SoroFBF8FF,
            // ),
            content: Text(
              // 'Do you want to Exit App',
              'Are you sure you want to close the Stepmint?',
              textAlign: TextAlign.center,
              style: StyleUtility.ts14white400Soro,
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: [
              CustomButton(
                buttonText: AppStrings.buttonYes,
                width: getWidth(0.2),
                height: 30.h,
                fontsize: 12.sp,
                borderRadius: 4.r,
                onTap: () {
                  Navigator.of(context).pop(true);
                },
              ),
              CustomButton(
                buttonText: AppStrings.buttonNo,
                width: getWidth(0.2),
                height: 30.h,
                fontsize: 12.sp,
                borderRadius: 4.r,
                onTap: () {
                  Navigator.of(context).pop(false);
                },
              ),
            ],
          ));

  return showPopUp ?? false;
}
