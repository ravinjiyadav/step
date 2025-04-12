import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class CommonAlertDialog {
  static Future<bool?> showDialogCommonWithBoolValue(String text,
      String btnNameYes, String btnNameNo, VoidCallback onPressedYes,
      {String? title}) async {
    return await showDialog(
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
                SizedBox(width: 63.h, child: Image.asset(ImageUtility.logo)),
                SizedBox(height: 16.h),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: StyleUtility.soraRegularFBF8FFTextStyle
                      .copyWith(fontSize: 14.sp),
                ),
                SizedBox(height: 16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomButton(
                      buttonText: btnNameYes,
                      onTap: onPressedYes,
                      height: 32.h,
                      width: 105.w,
                      fontsize: 12.sp,
                      textStyle: StyleUtility.soraSemiBoldFFFFFTextStyle,
                    ),
                    SizedBox(width: 12.w),
                    CustomButton(
                      onTap: () {
                        Navigator.of(context).pop(false); // returns false
                      },
                      buttonText: btnNameNo,
                      height: 32.h,
                      width: 105.w,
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
          ),
        );
      },
    );
  }

  // static showDialogCommon(
  //   String text,
  //   String btnNameYes,
  //   String btnNameNo,
  //   VoidCallback onPressedYes,
  // ) async {
  //   return await showDialog(
  //     context: Get.context!,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         backgroundColor: Colors.transparent,
  //         elevation: 0,
  //         insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
  //         contentPadding: EdgeInsets.zero,
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(8.r),
  //         ),
  //         content: Container(
  //           padding: EdgeInsets.symmetric(horizontal: 21.w, vertical: 20.h),
  //           decoration: BoxDecoration(
  //             border: Border.all(
  //               color: ColorUtility.color565656.withAlpha(194),
  //             ),
  //             gradient: LinearGradient(
  //               colors: ColorUtility.gardientWarningBgColorWithOPacity,
  //             ),
  //             borderRadius: BorderRadius.circular(8.r),
  //           ),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               SizedBox(width: 53.w, child: Image.asset(ImageUtility.logo)),
  //               SizedBox(height: 16.h),
  //               Text(
  //                 text,
  //                 textAlign: TextAlign.center,
  //                 style: StyleUtility.soraRegularFBF8FFTextStyle
  //                     .copyWith(fontSize: 14.sp),
  //               ),
  //               SizedBox(height: 13.h),
  //               Row(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   CustomButton(
  //                     buttonText: btnNameYes,
  //                     onTap: onPressedYes,
  //                     height: 32.h,
  //                     width: 105.w,
  //                     fontsize: 12.sp,
  //                     textStyle: StyleUtility.soraSemiBoldFFFFFTextStyle,
  //                   ),
  //                   SizedBox(width: 12.w),
  //                   CustomButton(
  //                     onTap: () {
  //                       Navigator.of(context).pop(false); // returns false
  //                     },
  //                     buttonText: btnNameNo,
  //                     height: 32.h,
  //                     width: 105.w,
  //                     fontsize: 12.sp,
  //                     textStyle: StyleUtility.soraSemiBoldFFFFFTextStyle,
  //                   ),
  //                 ],
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }
}
