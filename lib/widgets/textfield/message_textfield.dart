// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';

Widget messageBoxQueryTextField(
    String title,
    TextEditingController textEditingController,
    String? Function(String?)? validator1) {
  return
      // SizedBox(
      //     child: Column(
      //   children: [
      // Row(
      //   children: [
      //     Text(
      //       title,
      //       style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
      //           fontSize: TextSizeUtility.textSize16.sp,
      //           fontWeight: FontWeight.w400),
      //     ),
      //     Text("*",
      //         style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
      //           fontSize: TextSizeUtility.textSize16.sp,
      //           color: ColorUtility.colorFC2E2E,
      //           fontWeight: FontWeight.w400,
      //         ))
      //   ],
      // ),
      // sizedboxheight(8),
      // TextFormField(
      //   controller: textEditingController,
      //   textAlign: TextAlign.start,
      //   maxLines: 5,
      //   style: StyleUtility.inputTextStyle,
      //   textAlignVertical: TextAlignVertical.center,
      //   validator: validator1,
      //   textInputAction: TextInputAction.done,
      //   decoration: InputDecoration(
      //     fillColor: Colors.transparent,
      //     hintStyle: StyleUtility.hintTextStyle,
      //     hintText: AppStrings.hintDescription,
      //     border: OutlineInputBorder(
      //       borderRadius: BorderRadius.circular(4.r),
      //       borderSide: BorderSide(
      //           color: ColorUtility.colorFBF8FF .withValues(alpha:0.30), width: 1),
      //     ),
      //     disabledBorder: OutlineInputBorder(
      //       borderRadius: BorderRadius.circular(10.r),
      //       borderSide: BorderSide(
      //           color: ColorUtility.colorFBF8FF .withValues(alpha:0.30), width: 1),
      //     ),
      //     enabledBorder: OutlineInputBorder(
      //       borderRadius: BorderRadius.circular(4.r),
      //       borderSide: BorderSide(
      //           color: ColorUtility.colorFBF8FF .withValues(alpha:0.30), width: 1),
      //     ),
      //     focusedBorder: OutlineInputBorder(
      //       borderRadius: BorderRadius.circular(4.r),
      //       borderSide: BorderSide(
      //           color: ColorUtility.colorFBF8FF .withValues(alpha:0.30), width: 1),
      //     ),
      //     focusedErrorBorder: OutlineInputBorder(
      //       borderRadius: BorderRadius.circular(4.r),
      //       borderSide: BorderSide(
      //           color: ColorUtility.colorFBF8FF .withValues(alpha:0.30), width: 1),
      //     ),
      //     errorBorder: OutlineInputBorder(
      //       borderRadius: BorderRadius.circular(4.r),
      //       borderSide: BorderSide(
      //         color: ColorUtility.color999999,
      //       ),
      //     ),
      //   ),
      // ),

      BlacktextField(
    title: "Query",
    maxLine: 5,
    controller: textEditingController,
    validators: validator1,
    hintText:AppStrings.hintDescription,
    // )
    //   ],
    // )
  );
}
