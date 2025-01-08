import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';


// toast
showToast(String msg, {Color color = Colors.red}) {

  // Fluttertoast.showToast(
  //     msg: msg,
  //     toastLength: Toast.LENGTH_LONG,
  //    // gravity: ToastGravity.BOTTOM,
  //     gravity: ToastGravity.TOP,
  //     timeInSecForIosWeb: 1,
  //     backgroundColor: color,
  //     // textColor: color == Colors.red
  //     //     ? Colors.black87
  //     //     : ColorUtility.whiteColor,
  //     textColor: ColorUtility.whiteColor,
  //     fontSize: 12.sp);

  Flushbar(
    message:
    msg,
    titleSize: 18,
    // messageSize: 16,
    duration: Duration(seconds: 3),
    flushbarPosition: FlushbarPosition.TOP,
    backgroundColor: color,
    borderRadius: BorderRadius.circular(10.r),
    margin: EdgeInsets.symmetric(horizontal: 16.w,vertical: 10.h), // A
    icon: Icon(
      Icons.info_outline,
      color: Colors.white,
    ),
  ).show(Get.context!);
}
