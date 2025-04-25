// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class DrawerTileWidget extends StatelessWidget {
  final String title;
  final bool showArrowIcon;
  final String image;
  final VoidCallback onTap;
  const DrawerTileWidget({
    super.key,
    this.showArrowIcon = true,
    required this.title,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding:
            EdgeInsets.only(left: 16.w, right: 16.w, top: 10.h, bottom: 10.h),
        child: Row(
          children: [
            SizedBox(
              width: 32.w,
              height: 32.h,
              child: Image.asset(
                image,
                fit: BoxFit.fill,
              ),
            ),
            SizedBox(width: 15.w),
            Expanded(
              child: Text(
                title,
                style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                    fontSize: TextSizeUtility.textSize16.sp,
                    color: ColorUtility.whiteColor),
              ),
            ),
            !showArrowIcon
                ? Container()
                : Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white,
                    size: 20.sp,
                  )
          ],
        ),
      ),
    );
  }
}
