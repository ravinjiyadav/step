// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/networking/uitil_function.dart' show apiPeramDouble;
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class SelectWalletWidget extends StatelessWidget {
  final String title;
  final String balance;
  final String buttonTextFirst;
  final String? buttonTextSecond;
  final String? buttonTextThird;
  final String coinName;
  final VoidCallback? onButtonTap1;
  final VoidCallback? onButtonTap2;
  final VoidCallback? onButtonTap3;

  const SelectWalletWidget({
    required this.title,
    required this.balance,
    this.onButtonTap1,
    this.onButtonTap2,
    required this.buttonTextFirst,
    this.buttonTextSecond, required this.coinName, this.buttonTextThird, this.onButtonTap3,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8.0),
        // Ensures ripple effect follows the border
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            image: DecorationImage(
              image: ExactAssetImage(ImageUtility.selectWalletBgImage),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 32.h,
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ColorUtility.color56E3FF.withValues(alpha: 0.10),
                    ),
                    child: Image.asset(ImageUtility.walletNewIcon),
                  ),
                  SizedBox(width: 15.w),
                  Expanded(
                    child: Text(
                      title,
                      style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Container(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          width: 15.w,
                          child: Image.asset(
                              coinName == AppStrings.coinName ?  ImageUtility.anantCoinIcon :
                              ImageUtility.coinIcon),
                        ),
                        SizedBox(width: 5.w),
                        RichText(
                          textAlign: TextAlign.right,
                          text: TextSpan(
                            text: balance,
                            style: StyleUtility.soraBoldFBF8FFTextStyle
                                .copyWith(fontSize: 12.sp),
                            children:  <TextSpan>[
                              TextSpan(
                               // text: ' MNT',
                                text: ' $coinName',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 8,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomButton(
                    buttonText: buttonTextFirst,
                    image: buttonTextFirst == "Withdraw"
                        ? ImageUtility.withdraw
                        : null,
                    onTap: onButtonTap1,
                    fontsize: 12.sp,
                    height: 30.h,
                    width: 150.w,
                  ),
                  buttonTextSecond == null
                      ? Container()
                      : CustomButton(
                          buttonText: buttonTextSecond ?? "",
                          onTap: onButtonTap2,
                          buttonType: ButtonType.enabledBorder,
                          fontsize: 12.sp,
                          height: 30.h,
                          width: 150.w,
                        ),
                ],
              ),

              SizedBox(height: 10.h),

              buttonTextThird == null
                  ? Container()
                  : CustomButton(
                buttonText: buttonTextThird ?? "",
                onTap: onButtonTap3,
                buttonType: ButtonType.enabledBorder,
                fontsize: 12.sp,
                height: 30.h,
              ),


            ],
          ),
        ),
      ),
    );
  }
}
