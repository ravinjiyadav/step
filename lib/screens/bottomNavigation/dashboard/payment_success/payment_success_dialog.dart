import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/common_header/common_menu_header.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class PaymentSuccessDialog extends StatelessWidget {
  const PaymentSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: Column(
      children: [
        Expanded(
          child: Stack(children: [
            SizedBox(
              height: 198.h,
              child: Image.asset(ImageUtility.commonHeaderImg),
            ),
            Positioned(
              bottom: 0.0,
              child: SizedBox(
                height: 198.h,
                child: Image.asset(ImageUtility.commonFooterBgImg),
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: Column(
                  children: [
                    SizedBox(
                      height: 135.h,
                    ),
                    Container(
                      height: 400.h,
                      width: getWidth(),
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.w),
                          border: Border.all(color: ColorUtility.color1B1B1B),
                          color:
                              ColorUtility.color000000.withValues(alpha: 0.30)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                            height: 50.h,
                          ),
                          Text(
                            "Payment Success!",
                            style: StyleUtility.soraBoldFFFFFTextStyle
                                .copyWith(fontSize: 16.sp),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          Text(
                            "Your payment has been successfully done.",
                            style: StyleUtility.soraSemiBoldFFFFFTextStyle
                                .copyWith(fontSize: 10.sp),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 42.w),
                            child: Divider(
                              color: ColorUtility.colorFFFFF
                                  .withValues(alpha: 0.16),
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Text(
                            "Total Payment",
                            style: StyleUtility.soraRegularFFFFFTextStyle
                                .copyWith(
                                    fontSize: 12.sp,
                                    color: ColorUtility.colorFFFFF
                                        .withValues(alpha: 0.72)),
                          ),
                          SizedBox(
                            height: 8.h,
                          ),
                          Text(
                            "\$ 320,55",
                            style: StyleUtility.soraBoldFFFFFTextStyle.copyWith(
                              fontSize: 24.sp,
                            ),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 42.w),
                            child: Divider(
                              color: ColorUtility.colorFFFFF
                                  .withValues(alpha: 0.16),
                            ),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Date & Time",
                                style: StyleUtility.soraRegularFFFFFTextStyle
                                    .copyWith(fontSize: 12.sp),
                              ),
                              Text(
                                "25 - 03 - 2025, 10:30 PM",
                                style: StyleUtility.soraBoldFFFFFTextStyle
                                    .copyWith(fontSize: 12.sp),
                              )
                            ],
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Transection ID",
                                  style: StyleUtility.soraRegularFFFFFTextStyle
                                      .copyWith(fontSize: 12.sp),
                                ),
                                Text(
                                  "12165411321",
                                  style: StyleUtility.soraBoldFFFFFTextStyle
                                      .copyWith(fontSize: 12.sp),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 32.h,
                          ),
                          CustomButton(
                            buttonText: "Done",
                            borderRadius: 4.0,
                            height: 40.h,
                          ),
                          SizedBox(
                            height: 32.h,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ]),
        )
      ],
    )));
  }
}
