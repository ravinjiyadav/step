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
  String? Function(String?)? validator1,
) {
  return BlacktextField(
    title: "Query",
    maxLine: 5,
    controller: textEditingController,
    validators: validator1,
    hintText: AppStrings.hintDescription,
  );
}
