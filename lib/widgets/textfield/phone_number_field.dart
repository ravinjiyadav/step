// ignore_for_file: unnecessary_null_in_if_null_operators

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class PhoneNumberTextField extends StatelessWidget {
  const PhoneNumberTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.style,
    this.initialCountryCode,
    this.dropdownTextStyle,
    required this.hintText,
    this.hintTextStyle,
    this.textInputType,
    this.onTapTextField,
    this.inputFormatter,
    this.isEnable = true,
    this.onFocusChange,
    this.title,
    this.fillColor,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.disabledBorderColor,
    this.borderColor,
    this.suffixIcon,
    this.borderRadius,
    this.validators,
    this.onChanged,
    this.disabledBorderRadius,
    this.onCountryChanged,
    this.borderTransparent = false,
    this.borderDisableTransparent = false,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final TextStyle? style;
  final TextStyle? dropdownTextStyle;
  final String? initialCountryCode;
  final String hintText;
  final Color? fillColor;
  final TextStyle? hintTextStyle;
  final TextInputType? textInputType;
  final Color? enabledBorderColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? disabledBorderColor;
  final BorderRadius? disabledBorderRadius;
  final List<TextInputFormatter>? inputFormatter;
  final VoidCallback? onTapTextField;
  final bool? isEnable;
  final Widget? suffixIcon;
  final ValueChanged<bool>? onFocusChange;
  final String? title;
  final BorderRadius? borderRadius;
  final FutureOr<String?> Function(PhoneNumber?)? validators;
  final PhoneNumber? Function(PhoneNumber?)? onChanged;
  final Country? Function(Country?)? onCountryChanged;
  final bool? borderTransparent;
  final bool? borderDisableTransparent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // title != null
        //     ? Padding(
        //         padding: EdgeInsets.only(bottom: 8.h),
        //         child: Text(
        //           title ?? "",
        //           style: StyleUtility.ts14white400SoroFBF8FF
        //               .copyWith(fontSize: TextSizeUtility.textSize16.sp),
        //         ))
        //     : SizedBox(),
        IntlPhoneField(
          controller: controller,
          enabled: isEnable ?? true,
          inputFormatters:
              inputFormatter ??
              [
                FilteringTextInputFormatter.deny(
                  RegExp(r'\s'),
                ), // Denies spaces
              ],
          keyboardType: TextInputType.number,
          showCursor: true,
          cursorColor: ColorUtility.colorFBF8FF,
          textAlign: TextAlign.start,
          style:
              style ??
              StyleUtility.ts14white400SoroFBF8FF.copyWith(
                fontSize: TextSizeUtility.textSize14.sp,
              ),
          decoration: InputDecoration(
            label: title != null
                ? RichText(
                    text: TextSpan(
                      text: '$title',
                      style: StyleUtility.ts14white400SoroFBF8FF.copyWith(
                        fontSize: TextSizeUtility.textSize14.sp,
                      ),
                      children: [
                        TextSpan(
                          text: '*',
                          style: TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                  )
                : Container(),
            hintText: hintText,
            hintStyle:
                hintTextStyle ??
                StyleUtility.hintTextStyle.copyWith(
                  color: ColorUtility.color999999,
                  fontSize: TextSizeUtility.textSize14.sp,
                ),
            contentPadding: EdgeInsets.only(
              top: 10.h,
              bottom: 10.h,
              right: 8.w,
              left: 16.w,
            ),
            filled: true,
            counterText: "",
            fillColor: fillColor ?? Colors.transparent,
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(8.r),
              borderSide: BorderSide(
                width: 1,
                color: borderColor ?? ColorUtility.colorEEEEEE,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: disabledBorderRadius ?? BorderRadius.circular(10.r),
              borderSide: borderDisableTransparent == true
                  ? BorderSide.none
                  : BorderSide(
                      width: 1,
                      color: disabledBorderColor ?? ColorUtility.color686868,
                    ),
            ),
            // enabledBorder: OutlineInputBorder(
            //   borderRadius: borderRadius ?? BorderRadius.circular(5.r),
            //   borderSide: borderTransparent == true
            //       ? BorderSide.none
            //       : BorderSide(
            //           color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
            //           width: 1),
            // ),
            focusedBorder: OutlineInputBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(8.r),
              borderSide: BorderSide(
                width: 1,
                color:
                    focusedBorderColor ??
                    ColorUtility.colorEEEEEE, // focused color
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(8.r),
              borderSide: BorderSide(width: 1, color: ColorUtility.colorEEEEEE),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(8.r),
              borderSide: BorderSide(width: 1, color: ColorUtility.colorC80000),
            ),
            errorStyle: StyleUtility.soraRegularC80000extStyle.copyWith(
              fontSize: 12.sp,
            ),
          ),
          validator: (phone) {
            // Custom validation logic
            if (phone == null || phone.number.isEmpty) {
              return 'Phone number is required';
            }
            return null; // If validation passes
          },
          initialValue: initialValue,
          initialCountryCode: initialCountryCode,
          languageCode: "en",
          dropdownIcon: const Icon(
            Icons.keyboard_arrow_down_outlined,
            color: ColorUtility.colorFBF8FF,
          ),
          dropdownIconPosition: IconPosition.trailing,
          dropdownTextStyle:
              dropdownTextStyle ?? StyleUtility.ts14white400SoroFBF8FF,
          onChanged: onChanged,
          onCountryChanged: onCountryChanged,
          flagsButtonPadding: EdgeInsets.only(left: 5.h),
          
          pickerDialogStyle: PickerDialogStyle(
            backgroundColor: ColorUtility.color202020,
            searchFieldCursorColor: Colors.black,
            searchFieldInputDecoration: InputDecoration(
              labelStyle: TextStyle(
                color: Colors.white
              ),
              hintText: 'Search country',
              hintStyle: TextStyle(color: Colors.black),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.white),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.white),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.white),
              ),
            ),
            countryNameStyle: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            countryCodeStyle: TextStyle(color: Colors.white, fontSize: 12.sp),
          ),
        ),
      ],
    );
  }
}
