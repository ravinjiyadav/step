import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';

import '../../utilities/style_utility.dart';

AppBar appbarOnlyTitleCenter(String titleText,
    {bool centerTitle = true, bool isBackBtnShow = false}) {
  return AppBar(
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
      // style: StyleUtility.soraRegularWhiteTextStyle,
      style: StyleUtility.ts24white400SoroFBF8FF.copyWith(fontSize: 22.sp),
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

AppBar appbarOnlyTitleRightAction(String titleText,
    {bool centerTitle = true, bool isBackBtnShow = false}) {
  return AppBar(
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
      style: StyleUtility.soraRegularWhiteTextStyle,
    ),
    // actions: [
    //   Center(
    //     child: Row(
    //       children: [
    //         InkWell(
    //           onTap: () {},
    //           child: Text(
    //             "History",
    //             style: StyleUtility.soraRegularWhiteTextStyle,
    //           ),
    //         ),
    //         sizedboxWidth(15.w)
    //       ],
    // ),
    // )
    // ],
  );
}
