import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class CommonDialogs {
  static Future<bool> connectWalletDialog(
      {required VoidCallback onConnect}) async {
    final showPopUp = await showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
            contentPadding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),

            // title: SizedBox(
            //   width: double.infinity,
            //   child: Text("Connect Wallet",
            //       textAlign: TextAlign.center,
            //       style: StyleUtility.ts16white700SoroFBF8FF
            //           .copyWith(fontSize: TextSizeUtility.textSize16.sp)),
            // ),
            content: Container(
              // width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(horizontal: 21.w, vertical: 20.h),
              decoration: BoxDecoration(
                border: Border.all(
                  color: ColorUtility.color565656.withAlpha(194),
                ),
                color: Colors.black,
                // gradient: LinearGradient(
                //   colors: ColorUtility.gardientWarningBgColorWithOPacity,
                // ),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 16.h),
                  Text("Connect Wallet",
                      textAlign: TextAlign.center,
                      style: StyleUtility.ts16white700SoroFBF8FF
                          .copyWith(fontSize: TextSizeUtility.textSize16.sp)),
                  SizedBox(height: 16.h),
                  Text(
                    "Final Wallet Address This can’t be changed later. Verify before saving.",
                    textAlign: TextAlign.center,
                    style: StyleUtility.soraRegularFBF8FFTextStyle
                        .copyWith(fontSize: 14.sp),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomButton(
                        buttonText: AppStrings.buttonConnect,
                        onTap: () {
                          Get.back();
                          onConnect();
                        },
                        width: getWidth(0.23),
                        height: getHeight(0.045),
                        fontsize: 12.sp,
                        textStyle: StyleUtility.soraSemiBoldFFFFFTextStyle,
                      ),
                      SizedBox(width: 12.w),
                      CustomButton(
                        onTap: () {
                                Navigator.of(context).pop(false);
                        },
                        buttonText: AppStrings.buttonCancel,
                        width: getWidth(0.23),
                        height: getHeight(0.045),
                        fontsize: 12.sp,
                        textStyle: StyleUtility.soraSemiBoldFFFFFTextStyle,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  )
                ],
              ),
            )

            // SizedBox(
            //   width: double.infinity,
            //   child: Text(
            //    //   "⚠️ Warning: This is your final wallet address. Once saved, it cannot be changed. Please ensure it's correct before continuing.",
            //       "Final Wallet Address This can’t be changed later. Verify before saving.",
            //       textAlign: TextAlign.center,
            //       style: StyleUtility.ts14white400Soro),
            // ),
            // actionsAlignment: MainAxisAlignment.center,
            // actions: <Widget>[
            //   Button(
            //     onPressed: () async {
            //       Get.back();
            //       onConnect();
            //     },
            //     buttonName: AppStrings.buttonConnect,
            //     btnWidth: getWidth(0.23),
            //     btnHeight: getHeight(0.045),
            //     btnfontsize: 12.sp,
            //     borderRadius: borderRadiuscircular(3.r),
            //   ),
            //   sizedboxWidth(10),
            //   Button(
            //     onPressed: () {
            //       Navigator.of(context).pop(false);
            //     },
            //     buttonName: AppStrings.buttonCancel,
            //     btnWidth: getWidth(0.23),
            //     btnHeight: getHeight(0.045),
            //     btnfontsize: 12.sp,
            //     borderRadius: borderRadiuscircular(3.r),
            //   ),
            // ],
            );
      },
    );

    return showPopUp ?? false;
  }
}
