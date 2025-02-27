// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class SelectWalletWidget extends StatelessWidget {
  final String title;
  final String balance;
  final bool withdrawButtonShow;
  final VoidCallback onTap;

  const SelectWalletWidget(
      {required this.title,
      required this.balance,
      required this.onTap,
      required this.withdrawButtonShow});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            image: DecorationImage(
                image: ExactAssetImage(ImageUtility.selectWalletBgImage),
                fit: BoxFit.cover)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 32.h,
              // width: 32.w,
              padding: EdgeInsets.all(5.w),
              decoration: BoxDecoration(
                  shape: BoxShape.circle, color: ColorUtility.bgColor),
              child: Image.asset(ImageUtility.walletIcon),
            ),
            SizedBox(
              width: 15.w,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: StyleUtility.soraRegular999999TextStyle
                        .copyWith(fontSize: 12.sp),
                  ),
                  SizedBox(height: 5.h),
                  RichText(
                      text: TextSpan(
                    text: balance,
                    style: StyleUtility.soraBoldFBF8FFTextStyle
                        .copyWith(fontSize: 14.sp),
                    children: const <TextSpan>[
                      TextSpan(
                          text: ' MNT',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 8)),
                    ],
                  ))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
