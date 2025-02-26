// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class SelectWalletWidget extends StatelessWidget {
  final String title;
  final String balance;
  final bool withdrawButtonShow;

  const SelectWalletWidget(
      {required this.title,
      required this.balance,
      required this.withdrawButtonShow});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          image: DecorationImage(
              image: ExactAssetImage(ImageUtility.selectWalletBgImage),
              fit: BoxFit.cover)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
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
                        text: 'MNT',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 8)),
                  ],
                ))
              ],
            ),
          ),
          !withdrawButtonShow
              ? Container()
              : Container(
                  height: 44.h,
                  decoration: BoxDecoration(
                    gradient:
                        LinearGradient(colors: ColorUtility.blueGradientColor),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: MaterialButton(
                    onPressed: () {
                      Routes.withdrawScreen();
                      // Get.back();
                    },
                    child: Row(
                      children: [
                        SizedBox(
                          height: 22.h,
                          child: Image.asset(ImageUtility.withdraw),
                        ),
                        sizedboxWidth(5),
                        Text(
                          "Withdraw",
                          maxLines: 1,
                          style: StyleUtility.soraRegularWhiteTextStyle
                              .copyWith(
                                  fontSize: TextSizeUtility.textSize14.sp),
                        ),
                      ],
                    ),
                  ))
        ],
      ),
    );
  }
}
