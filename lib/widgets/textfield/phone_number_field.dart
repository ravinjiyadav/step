import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class PhoneNumberTextField extends StatelessWidget {
  const PhoneNumberTextField(
      {super.key,
      this.controller,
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
      this.borderRadius,
      this.validators,
      this.onChanged,
      this.onCountryChanged});

  final TextEditingController? controller;
  final String hintText;
  final Color? fillColor;
  final TextStyle? hintTextStyle;
  final TextInputType? textInputType;
  final Color? enabledBorderColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? disabledBorderColor;
  final List<TextInputFormatter>? inputFormatter;
  final VoidCallback? onTapTextField;
  final bool? isEnable;
  final ValueChanged<bool>? onFocusChange;
  final String? title;
  final BorderRadius? borderRadius;
  final FutureOr<String?> Function(PhoneNumber?)?validators;
  final PhoneNumber? Function(PhoneNumber?)? onChanged;
  final Country? Function(Country?)? onCountryChanged;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      title != null
          ? Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Text(
                title ?? "",
                style: StyleUtility.ts14white400SoroFBF8FF
                    .copyWith(fontSize: TextSizeUtility.textSize16.sp),
              ))
          : SizedBox(),
      GestureDetector(
          onTap: isEnable == true ? null : onTapTextField,
          child: Focus(
            onFocusChange: onFocusChange,
            child:

                //  TextFormField(
                //   maxLength: maxLength,
                //   enabled: isEnable ?? true,
                //   obscureText: passwordObscure ?? false,
                //   controller: controller,
                //   validator: validators ?? null,
                //   textAlign: TextAlign.start,
                //   keyboardType: textInputType ?? TextInputType.text,
                //   maxLines: maxLine ?? 1,
                //   onChanged: (value) {
                //     onChange?.call(value);
                //   },
                //   style: StyleUtility.inputTextStyle.copyWith(
                //     fontSize: TextSizeUtility.textSize14.sp,
                //   ),
                //   textAlignVertical: TextAlignVertical.center,
                //   inputFormatters: inputFormatter,
                //   cursorColor: ColorUtility.colorFBF8FF,
                //   decoration: InputDecoration(
                //     counterText: counterText,
                //     contentPadding:
                //         EdgeInsets.only(left: 8.w, top: 12, bottom: 12, right: 8.w),
                //     filled: true,
                //     fillColor: fillColor ?? ColorUtility.color0D0D0E,
                //     hintStyle: hintTextStyle ??
                //         StyleUtility.hintTextStyle.copyWith(
                //           color: ColorUtility.color999999,
                //           fontSize: TextSizeUtility.textSize14.sp,
                //         ),
                //     hintText: hintText,
                //     border: OutlineInputBorder(
                //       borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                //       borderSide: BorderSide(
                //         width: 1,
                //         color: borderColor ??
                //             ColorUtility.color999999.withOpacity(0.25),
                //       ),
                //     ),
                //     disabledBorder: OutlineInputBorder(
                //       borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                //       borderSide: BorderSide(
                //         width: 1,
                //         color: disabledBorderColor ??
                //             ColorUtility.color999999.withOpacity(0.25),
                //       ),
                //     ),
                //     enabledBorder: OutlineInputBorder(
                //       borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                //       borderSide: BorderSide(
                //         width: 1,
                //         color: enabledBorderColor ??
                //             ColorUtility.color999999.withOpacity(0.25),
                //       ),
                //     ),
                //     focusedBorder: OutlineInputBorder(
                //       borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                //       borderSide: BorderSide(
                //         width: 1,
                //         color: focusedBorderColor ??
                //             ColorUtility.color999999
                //                 .withOpacity(0.25), // focused color
                //       ),
                //     ),
                //     focusedErrorBorder: OutlineInputBorder(
                //       borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                //       borderSide: BorderSide(
                //         width: 1,
                //         color: ColorUtility.color999999.withOpacity(0.25),
                //       ),
                //     ),
                //     errorBorder: OutlineInputBorder(
                //       borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                //       borderSide: BorderSide(
                //         width: 1,
                //         color: ColorUtility.colorC80000,
                //       ),
                //     ),
                //     prefixIcon: (prefixIcon != null)
                //         ? Padding(
                //             padding: EdgeInsets.all(10),
                //             child: Image.asset(
                //               prefixIcon ?? "",
                //               height: 10,
                //             ))
                //         : null,
                //     suffixIcon: suffixImage != null && suffixImage == 'password'
                //         ? passwordObscure == false
                //             ? SizedBox(
                //                 height: 25.sp,
                //                 child: InkWell(
                //                   onTap: onTapObscure,
                //                   child: Icon(
                //                     Icons.visibility_outlined,
                //                     color:
                //                         ColorUtility.color737373.withOpacity(0.50),
                //                     weight: 1.0,
                //                   ),
                //                 ),
                //               )
                //             : SizedBox(
                //                 height: 25.sp,
                //                 child: InkWell(
                //                   onTap: onTapObscure,
                //                   child: Icon(
                //                     Icons.visibility_off_outlined,
                //                     color:
                //                         ColorUtility.color737373.withOpacity(0.50),
                //                     weight: 1.0,
                //                   ),
                //                 ),
                //               )
                //         : suffixImage != null
                //             ? SizedBox(
                //                 height: 25.sp,
                //                 child: Container(
                //                   padding: EdgeInsets.symmetric(vertical: 10),
                //                   child: InkWell(
                //                     onTap: onsuffixIconTap,
                //                     child: Image.asset(
                //                       suffixImage!,
                //                     ),
                //                   ),
                //                 ),
                //               )
                //             : null,
                //     focusColor: Colors.white,
                //   ),
                // ),

                IntlPhoneField(
              controller: controller,
              inputFormatters: inputFormatter,
              keyboardType: TextInputType.number,
              showCursor: false,
              cursorColor: ColorUtility.colorFBF8FF,
              textAlign: TextAlign.start,
              style: StyleUtility.ts14white400SoroFBF8FF
                  .copyWith(fontSize: TextSizeUtility.textSize16.sp),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: hintTextStyle ??
                    StyleUtility.hintTextStyle.copyWith(
                      color: ColorUtility.color999999,
                      fontSize: TextSizeUtility.textSize14.sp,
                    ),
                contentPadding:
                    EdgeInsets.only(top: 10.h, bottom: 10.h, right: 8.w),
                filled: true,
                counterText: "",
                fillColor: fillColor ?? ColorUtility.color202020,
                border: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: borderColor ??
                        ColorUtility.color999999.withOpacity(0.25),
                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: disabledBorderColor ??
                        ColorUtility.color999999.withOpacity(0.25),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: enabledBorderColor ??
                        ColorUtility.color999999.withOpacity(0.25),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: focusedBorderColor ??
                        ColorUtility.color999999
                            .withOpacity(0.25), // focused color
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: ColorUtility.color999999.withOpacity(0.25),
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: ColorUtility.colorC80000,
                  ),
                ),
              ),
              validator:validators
              //  (phone) {
              //       // Custom validation logic
              //       if (phone == null || phone.number.isEmpty) {
              //         return 'Phone number is required';
              //       }
              //       return null; // If validation passes
              //     } 
                  ??
                  null,
              initialCountryCode: 'IN',
              languageCode: "en",
              dropdownIcon: const Icon(
                Icons.keyboard_arrow_down_outlined,
                color: ColorUtility.colorFBF8FF,
              ),
              dropdownIconPosition: IconPosition.trailing,
              dropdownTextStyle: StyleUtility.ts14white400SoroFBF8FF
                  .copyWith(fontSize: TextSizeUtility.textSize16.sp),
              onChanged: onChanged ?? null,
              onCountryChanged: onCountryChanged,

              // onCountryChanged: (country) {
              //   controller.phoneNumberController
              //       .clear();
              // },
              // onChanged: (PhoneNumber value) {
              //   AppLogger.logD(
              //       "Value number${value.completeNumber}");
              //   controller.countryCode =

              //   AppLogger.logD(
              //       "country code is from input number ${controller.countryCode}");
              //   controller.update();
              // },
              flagsButtonPadding: EdgeInsets.only(left: 5.h),
            ),
          ))
    ]);
  }
}
