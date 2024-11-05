import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

// by defaul Red
SnackbarController showToastSnakBar(String msg,
    {bool isError = false,
    IconData? leadingIcon,
    String? title = 'Message',
    Color? textColor,
    Color bgColor = Colors.red,
    String? trelingBtnText,
    VoidCallback? trelingBtnOnPressed,
    SnackPosition snackPosition = SnackPosition.BOTTOM,
    double? borderRadius}) {
  if (isError) {
    leadingIcon = Icons.error_outline;
    textColor = Colors.white;
    title = 'Error';
    bgColor = Colors.red;
  } else {
    leadingIcon = Icons.message_outlined;
    textColor = ColorUtility.whiteColor;
    bgColor = ColorUtility.bgColor;
  }

  return Get.rawSnackbar(
    maxWidth: getWidth(0.8),
    margin: EdgeInsets.only(bottom: getHeight(0.07)),
    padding: EdgeInsets.all(8.w),
    snackPosition: snackPosition,
    borderRadius: borderRadius ?? 5.r,
    icon: Icon(
      leadingIcon,
      color: textColor,
    ),
    duration: const Duration(seconds: 2),
    backgroundColor: bgColor,
    snackStyle: SnackStyle.FLOATING,
    titleText: title == null
        ? null
        : Text(title,
            style:
                StyleUtility.ts15white600SoroFBF8FF.copyWith(color: textColor)),
    messageText: Text(msg, style: StyleUtility.ts14white400Soro),
    mainButton: trelingBtnText == null
        ? null
        : TextButton(
            onPressed: trelingBtnOnPressed, child: Text(trelingBtnText)),
  );
}

// toast
showToast(String msg, {Color color = Colors.red}) {
  Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_LONG,
     // gravity: ToastGravity.BOTTOM,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 1,
      backgroundColor: color,
      // textColor: color == Colors.red
      //     ? Colors.black87
      //     : ColorUtility.whiteColor,
      textColor: ColorUtility.whiteColor,
      fontSize: 12.sp);
}
