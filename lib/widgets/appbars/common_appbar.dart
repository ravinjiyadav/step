import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import '../../utilities/style_utility.dart';

AppBar appbarOnlyTitleCenter(String titleText,
    {bool centerTitle = true, bool isBackBtnShow = false}) {
  return AppBar(
    elevation: 0,
    centerTitle: centerTitle,
    backgroundColor: Colors.transparent,
    leading: !isBackBtnShow
        ? Container()
        : InkWell(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: ColorUtility.whiteColor,
              size: 20.h,
            ),
          ),
    title: Text(
      titleText,
      style: StyleUtility.ts24white400SoroFBF8FF.copyWith(fontSize: 18.sp),
    ),
  );
}

AppBar appbarOnlyTitleCenterBackgroundColorBlack(String titleText,
    {bool centerTitle = true, bool isBackBtnShow = false}) {
  return AppBar(
    centerTitle: centerTitle,
    backgroundColor: Colors.black,
    leading: !isBackBtnShow
        ? Container()
        : InkWell(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: ColorUtility.whiteColor,
              size: 20.h,
            ),
          ),
    title: Text(
      titleText,
      style: StyleUtility.soraRegularWhiteTextStyle,
    ),
  );
}

AppBar onlyBackBtnappbar() {
  return AppBar(
    backgroundColor: Colors.transparent,
    leading: InkWell(
      onTap: () {
        Get.back();
      },
      child: Icon(
        Icons.arrow_back_ios,
        color: ColorUtility.whiteColor,
        size: 20.h,
      ),
    ),
  );
}
