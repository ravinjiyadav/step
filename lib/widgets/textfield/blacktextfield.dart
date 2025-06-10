// ignore_for_file: prefer_typing_uninitialized_variables, prefer_const_constructors, unnecessary_null_in_if_null_operators

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class BlacktextField extends StatelessWidget {
  const BlacktextField({
    super.key,
    this.controller,
    required this.hintText,
    this.hintTextStyle,
    this.textInputType,
    this.passwordObscure = false,
    this.onPrefixIconTap,
    this.onTapTextField,
    this.onTapObscure,
    this.maxLine = 1,
    this.onsuffixIconTap,
    this.inputFormatter,
    this.suffixImage,
    this.validator,
    this.isEnable = true,
    this.maxLength,
    this.suffixIcon,
    this.onFocusChange,
    this.isFocus,
    this.prefixIcon,
    this.title,
    this.onChange,
    this.readonly,
    this.fillColor,
    this.counterText,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.disabledBorderColor,
    this.borderColor,
    this.borderRadius,
    this.validators,
    this.suffixIconSow = false,
    this.isAstricShow = true,
    this.suffixWidget,
  });

  final TextEditingController? controller;
  final String hintText;
  final Color? fillColor;
  final TextStyle? hintTextStyle;
  final TextInputType? textInputType;
  final bool? passwordObscure;
  final Color? enabledBorderColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? disabledBorderColor;
  final int? maxLine;
  final List<TextInputFormatter>? inputFormatter;
  final VoidCallback? onPrefixIconTap;
  final VoidCallback? onsuffixIconTap;
  final VoidCallback? onTapTextField;
  final VoidCallback? onTapObscure;
  final String? suffixImage;
  final Icon? suffixIcon;
  final bool? suffixIconSow;
  final FormFieldValidator? validator;
  final bool? isEnable;
  final int? maxLength;
  final ValueChanged<bool>? onFocusChange;
  final bool? isFocus;
  final String? prefixIcon;
  final String? title;
  final ValueChanged<String>? onChange;
  final String? counterText;
  final bool? readonly;
  final borderRadius;
  final String? Function(String?)? validators;
  final bool? isAstricShow;
  final Widget? suffixWidget;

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
        GestureDetector(
          onTap: isEnable == true ? null : onTapTextField,
          child: Focus(
            onFocusChange: onFocusChange,
            child: TextFormField(
              maxLength: maxLength,
              enabled: isEnable ?? true,
              obscureText: passwordObscure ?? false,
              controller: controller,
              validator: validators ?? null,
              textAlign: TextAlign.start,
              keyboardType: textInputType ?? TextInputType.text,
              maxLines: maxLine ?? 1,
              onChanged: (value) {
                onChange?.call(value);
              },
              style: StyleUtility.inputTextStyle.copyWith(
                fontSize: TextSizeUtility.textSize14.sp,
              ),
              textAlignVertical: TextAlignVertical.center,
              inputFormatters: inputFormatter,
              cursorColor: ColorUtility.colorFBF8FF,
              decoration: InputDecoration(
                alignLabelWithHint: true,
                label: RichText(
                  text: TextSpan(
                    text: '$title',
                    style: StyleUtility.ts14white400SoroFBF8FF.copyWith(
                      fontSize: TextSizeUtility.textSize14.sp,
                    ),
                    children: [
                      isAstricShow == false
                          ? TextSpan(text: '')
                          : TextSpan(
                              text: '*',
                              style: TextStyle(color: Colors.red),
                            ),
                    ],
                  ),
                ),
                // "$title*" ?? "",
                counterText: counterText,
                contentPadding: EdgeInsets.only(
                  left: 16.w,
                  top: 12,
                  bottom: 12,
                  right: 8.w,
                ),
                filled: true,
                fillColor: fillColor ?? Colors.transparent,
                hintStyle:
                    hintTextStyle ??
                    StyleUtility.hintTextStyle.copyWith(
                      color: ColorUtility.color999999,
                      fontSize: TextSizeUtility.textSize14.sp,
                    ),
                hintText: hintText,
                border: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: borderColor ?? ColorUtility.colorEEEEEE,
                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: disabledBorderColor ?? ColorUtility.color686868,
                  ),
                ),
                // enabledBorder: OutlineInputBorder(
                //   borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                //   borderSide: BorderSide(
                //     width: 1,
                //     color: enabledBorderColor ??
                //         ColorUtility.colorEEEEEE,
                //   ),
                // ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: focusedBorderColor ?? ColorUtility.colorEEEEEE,
                    // focused color
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: ColorUtility.color999999.withValues(alpha: 0.25),
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    width: 1,
                    color: ColorUtility.colorC80000,
                  ),
                ),
                errorStyle: StyleUtility.soraRegularC80000extStyle.copyWith(
                  fontSize: 12.sp,
                ),
                prefixIcon: (prefixIcon != null)
                    ? Padding(
                        padding: EdgeInsets.all(10),
                        child: Image.asset(prefixIcon ?? "", height: 10),
                      )
                    : null,
                suffix: suffixWidget,
                // suffixIcon: suffixImage != null && suffixImage == 'password'
                //     ? passwordObscure == false
                //           ? SizedBox(
                //               height: 18.sp,
                //               child: InkWell(
                //                 onTap: onTapObscure,
                //                 child: Icon(
                //                   Icons.visibility_outlined,
                //                   color: ColorUtility.color737373,
                //                   weight: 1.0,
                //                 ),
                //               ),
                //             )
                //           : SizedBox(
                //               height: 18.sp,
                //               child: InkWell(
                //                 onTap: onTapObscure,
                //                 child: Icon(
                //                   Icons.visibility_off_outlined,
                //                   color: ColorUtility.color737373,
                //                   weight: 1.0,
                //                 ),
                //               ),
                //             )
                //     : suffixImage != null
                //     ? SizedBox(
                //         height: 25.sp,
                //         child: Container(
                //           padding: EdgeInsets.symmetric(vertical: 10),
                //           child: InkWell(
                //             onTap: onsuffixIconTap,
                //             child: Image.asset(suffixImage!),
                //           ),
                //         ),
                //       )
                //     : suffixIconSow == true
                //     ? Icon(Icons.verified, color: Colors.green)
                //     : null,
                suffixIcon: _buildSuffixIcon(),
                focusColor: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget? _buildSuffixIcon() {
    // Case 1: Password field with toggle
    if (suffixImage == 'password') {
      return SizedBox(
        height: 18.sp,
        child: InkWell(
          onTap: onTapObscure,
          child: Icon(
            (passwordObscure ?? false)
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: ColorUtility.color737373,
            weight: 1.0,
          ),
        ),
      );
    }

    // Case 2: Custom image icon
    if (suffixImage != null) {
      return SizedBox(
        height: 25.sp,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: InkWell(
            onTap: onsuffixIconTap,
            child: Image.asset(suffixImage!),
          ),
        ),
      );
    }

    // Case 3: Verified icon
    if (suffixIconSow == true) {
      return const Icon(Icons.verified, color: Colors.green);
    }

    // Case 4: No icon
    return null;
  }
}
