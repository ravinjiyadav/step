// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';

class CustomButton extends StatelessWidget {
  final String buttonText;
  final bool isLoading;
  String? image;
  double? width;
  double? height;
  double? fontsize;
  double? borderRadius;
  final VoidCallback? onTap;
  final ButtonType? buttonType;
  final TextStyle? textStyle;
  bool? badge;
  String? badgeCount;

  CustomButton(
      {Key? key,
      required this.buttonText,
      this.onTap,
      this.image,
      this.width,
      this.height,
      this.fontsize,
      this.borderRadius,
      this.buttonType,
      this.isLoading = false,
      this.badge = false,
      this.badgeCount,
      this.textStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    Gradient gradient = LinearGradient(
        colors: buttonType == ButtonType.borderType
            ? ColorUtility.borderButtonColor
            : buttonType == ButtonType.disableType
                ? ColorUtility.btnDisableGradient
                : buttonType == ButtonType.greenButton
                    ? ColorUtility.greenButtonColor
                    : buttonType == ButtonType.enabledBorder
                        ? ColorUtility.borderEnabledButtonColor
                        : ColorUtility.blueGradientColor);

    return Container(
      height: height ?? 50.h,
      width: width ?? MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(borderRadius ?? 8),
        border: buttonType == ButtonType.borderType ||
                buttonType == ButtonType.enabledBorder
            ? Border.all(
                color: ColorUtility.colorD0D0D0.withValues(alpha: 0.30))
            : null,
      ),
      child: ElevatedButton(
          onPressed: isLoading ? null : onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            // shadowColor: Colors.transparent,
            shadowColor: Colors.transparent.withValues(alpha: 0.1),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: isLoading
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    image != null
                        ? SizedBox(
                            width: 25.w,
                            child: badge == true
                                ? Badge(
                                    isLabelVisible: true,
                                    label: const Text("2"),
                                    offset: const Offset(8, 8),
                                    backgroundColor:
                                        Theme.of(context).colorScheme.secondary,
                                    child: Image.asset(image!))
                                : Image.asset(image!))
                        : Container(),
                    Text(
                      buttonText,
                      maxLines: 1,
                      style:textStyle ?? StyleUtility.soraRegularWhiteTextStyle.copyWith(
                          fontSize: fontsize ?? 16.sp,
                          fontWeight: FontWeight.w600) ,
                    ),
                    sizedboxWidth(20.w),
                    Center(
                      child: SizedBox(
                        width: 15.w,
                        height: 15.h,
                        child: const CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    image != null
                        ? SizedBox(
                            width: 25.w,
                            height: 20.h,
                            child: image != null
                                ? SizedBox(
                                    width: 25.w,
                                    child: badge == true
                                        ? Badge(
                                            // isLabelVisible: true,
                                            label: Text(
                                              badgeCount.toString(),
                                              style: StyleUtility
                                                  .soraSemiBoldFBF8FFTextStyle
                                                  .copyWith(fontSize: 8.w),
                                            ),
                                            backgroundColor: Colors.red,
                                            child: Image.asset(image!))
                                        : Image.asset(image!))
                                : Container(),
                          )
                        : Container(),
                    sizedboxWidth(2.w),
                    Text(
                      buttonText,
                      maxLines: 1,
                      style:textStyle ?? StyleUtility.soraRegularWhiteTextStyle.copyWith(
                          fontSize: fontsize ?? 16.sp,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                )),
    );
  }
}
