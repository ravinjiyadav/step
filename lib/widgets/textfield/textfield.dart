// ignore_for_file: prefer_const_constructors, prefer_typing_uninitialized_variables, unnecessary_null_in_if_null_operators, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class SimpleTextField extends StatelessWidget {
  const SimpleTextField(
      {Key? key,
      required this.controller,
      this.borderTransparent = false,
      this.borderDisableTransparent = false,
      this.suffix,
      required this.hintText,
      this.textInputType,
      this.obscureTextPass,
      this.onPrefixIconTap,
      this.maxLine,
      this.inputFormatter,
      this.enabled,
      this.readOnly,
      this.fillColor,
      this.suffixImageShow,
      this.inputTextHeader,
      this.inputTextHeaderStyle,
      this.hintStyle,
      this.lableStyle,
      this.inputTextStyle,
      this.labelText,
      this.star,
      this.validators})
      : super(key: key);

  final TextEditingController controller;
  final String hintText;
  final TextInputType? textInputType;
  final bool? obscureTextPass;
  final int? maxLine;
  final List<TextInputFormatter>? inputFormatter;
  final VoidCallback? onPrefixIconTap;
  final bool? suffixImageShow;
  final bool? enabled;
  final bool? readOnly;
  final String? inputTextHeader;
  final TextStyle? inputTextHeaderStyle;
  final TextStyle? hintStyle;
  final TextStyle? lableStyle;
  final bool? star;
  final fillColor;
  final TextStyle? inputTextStyle;
  final String? Function(String?)? validators;
  final labelText;
  final bool? borderTransparent;
  final bool? borderDisableTransparent;
  final Widget? suffix;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        inputTextHeader != null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        inputTextHeader ?? "",
                        style: inputTextHeaderStyle ??
                            StyleUtility.soraRegularWhiteTextStyle.copyWith(
                                fontSize: TextSizeUtility.textSize16.sp,
                                fontWeight: FontWeight.w400),
                      ),
                      star == true
                          ? Text("*",
                              style: StyleUtility.soraRegularWhiteTextStyle
                                  .copyWith(
                                fontSize: TextSizeUtility.textSize16.sp,
                                color: ColorUtility.colorFC2E2E,
                                fontWeight: FontWeight.w400,
                              ))
                          : Container()
                    ],
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Container(
                    // height: 44,
                    alignment: Alignment.center,
                    child: TextFormField(
                      obscureText: obscureTextPass ?? false,
                      controller: controller,
                      textAlign: TextAlign.start,
                      readOnly: readOnly ?? false,
                      keyboardType: textInputType ?? TextInputType.text,
                      maxLines: maxLine ?? 1,
                      style: inputTextStyle ??
                          StyleUtility.inputTextStyle
                              .copyWith(color: ColorUtility.colorFFFFF),
                      textAlignVertical: TextAlignVertical.center,
                      inputFormatters: inputFormatter,
                      enabled: enabled ?? true,
                      validator: validators ?? null,
                      decoration: InputDecoration(
                        floatingLabelBehavior: FloatingLabelBehavior.never,
                        contentPadding:
                            EdgeInsets.only(left: 10.w, top: 2.h, right: 10.w),
                        filled: true,
                        fillColor: fillColor ?? Colors.transparent,
                        hintStyle: hintStyle ?? StyleUtility.hintTextStyle,
                        hintText: hintText,
                        label: Text(hintText),
                        labelStyle: lableStyle ?? StyleUtility.hintTextStyle,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4.r),
                          borderSide:
                              // borderTransparent == true
                              //     ? BorderSide.none
                              //     :

                              BorderSide(
                                  color: ColorUtility.colorFBF8FF
                                      .withValues(alpha: 0.30),
                                  width: 1),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: borderDisableTransparent == true
                              ? BorderRadius.circular(6.0)
                              : BorderRadius.circular(10.r),
                          borderSide: borderDisableTransparent == true
                              ? BorderSide.none
                              : BorderSide(
                                  color: ColorUtility.colorFBF8FF
                                      .withValues(alpha: 0.30),
                                  width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4.r),
                          borderSide: borderTransparent == true
                              ? BorderSide.none
                              : BorderSide(
                                  color: ColorUtility.colorFBF8FF
                                      .withValues(alpha: 0.30),
                                  width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4.r),
                          borderSide: BorderSide(
                              color: ColorUtility.colorFBF8FF
                                  .withValues(alpha: 0.30),
                              width: 1),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4.r),
                          borderSide: BorderSide(
                              color: ColorUtility.colorFBF8FF
                                  .withValues(alpha: 0.30),
                              width: 1),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4.r),
                          borderSide: BorderSide(
                            color: ColorUtility.color999999,
                          ),
                        ),
                        suffix: suffix ?? null,
                        suffixIcon: obscureTextPass == null ||
                                suffixImageShow == null ||
                                suffixImageShow == false
                            ? null
                            : InkWell(
                                onTap: onPrefixIconTap,
                                child: Icon(
                                  obscureTextPass == false
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: Colors.white,
                                )),
                        // suffixIcon: suffixImage != null
                        //     ? SizedBox(
                        //         height: 55.sp,
                        //         child: Padding(
                        //           padding:
                        //               EdgeInsets.symmetric(vertical: 20.sp),
                        //           child: InkWell(
                        //             onTap: onPrefixIconTap,
                        //             child: Image.asset(
                        //               suffixImage!,
                        //               height: 5.h,
                        //               // color: Colors.blue,
                        //             ),
                        //           ),
                        //         ),
                        //       )
                        //     : null,
                        focusColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              )
            : Container(
                // height: 55.sp,
                child: TextFormField(
                  obscureText: obscureTextPass ?? false,
                  controller: controller,
                  textAlign: TextAlign.start,
                  keyboardType: textInputType ?? TextInputType.text,
                  maxLines: maxLine ?? 1,
                  style: StyleUtility.inputTextStyle,
                  textAlignVertical: TextAlignVertical.center,
                  inputFormatters: inputFormatter,
                  readOnly: enabled ?? false,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(
                        left: 20.w, top: 16, bottom: 16, right: 5.w),
                    filled: true,
                    fillColor: Colors.white,
                    hintStyle: hintStyle ?? StyleUtility.hintTextStyle,
                    hintText: hintText,
                    label: labelText ?? null,
                    labelStyle: lableStyle ?? StyleUtility.hintTextStyle,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide:
                          //  borderTransparent == true
                          //         ? BorderSide.none
                          //         :
                          BorderSide(
                        color: ColorUtility.colorFBF8FF,
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide:
                          //  borderTransparent == true
                          //         ? BorderSide.none
                          //         :
                          BorderSide(
                        color: ColorUtility.colorFBF8FF,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF, // focused color
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.color999999,
                      ),
                    ),
                    suffixIcon: obscureTextPass == null ||
                            suffixImageShow == null ||
                            suffixImageShow == false
                        ? null
                        : InkWell(
                            onTap: onPrefixIconTap,
                            child: Icon(
                              obscureTextPass == false
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: Colors.white,
                            )),
                    // suffixIcon: suffixImageShow != null
                    //     ? SizedBox(
                    //         height: 55.sp,
                    //         child: Padding(
                    //           padding: EdgeInsets.symmetric(vertical: 20.sp),
                    //           child: InkWell(
                    //             onTap: onPrefixIconTap,
                    //             child: Image.asset(
                    //               suffixImageShow!,
                    //               height: 5.h,
                    //               // color: Colors.blue,
                    //             ),
                    //           ),
                    //         ),
                    //       )
                    //     : const SizedBox(),
                    focusColor: Colors.white,
                  ),
                ),
              ),
      ],
    );
  }
}

class ProfileEmailTextField extends StatelessWidget {
  const ProfileEmailTextField(
      {Key? key,
      required this.controller,
      this.borderTransparent = false,
      this.borderDisableTransparent = false,
      required this.hintText,
      this.textInputType,
      this.obscureTextPass,
      this.onPrefixIconTap,
      this.maxLine,
      this.inputFormatter,
      this.enabled,
      this.readOnly,
      this.fillColor,
      this.suffixImageShow,
      this.inputTextHeader,
      this.inputTextHeaderStyle,
      this.hintStyle,
      this.lableStyle,
      this.inputTextStyle,
      this.labelText,
      this.star,
      this.validators})
      : super(key: key);

  final TextEditingController controller;
  final String hintText;
  final TextInputType? textInputType;
  final bool? obscureTextPass;
  final int? maxLine;
  final List<TextInputFormatter>? inputFormatter;
  final VoidCallback? onPrefixIconTap;
  final bool? suffixImageShow;
  final bool? enabled;
  final bool? readOnly;
  final String? inputTextHeader;
  final TextStyle? inputTextHeaderStyle;
  final TextStyle? hintStyle;
  final TextStyle? lableStyle;
  final bool? star;
  final bool? borderTransparent;
  final bool? borderDisableTransparent;
  final fillColor;
  final TextStyle? inputTextStyle;
  final String? Function(String?)? validators;
  final labelText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        inputTextHeader != null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        inputTextHeader ?? "",
                        style: inputTextHeaderStyle ??
                            StyleUtility.soraRegularWhiteTextStyle.copyWith(
                                fontSize: TextSizeUtility.textSize16.sp,
                                fontWeight: FontWeight.w400),
                      ),
                      star == true
                          ? Text("*",
                              style: StyleUtility.soraRegularWhiteTextStyle
                                  .copyWith(
                                fontSize: TextSizeUtility.textSize16.sp,
                                color: ColorUtility.colorFC2E2E,
                                fontWeight: FontWeight.w400,
                              ))
                          : Container()
                    ],
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Container(
                    // height: 44,
                    alignment: Alignment.center,
                    child: TextFormField(
                      obscureText: obscureTextPass ?? false,
                      controller: controller,
                      textAlign: TextAlign.start,
                      readOnly: readOnly ?? false,
                      keyboardType: textInputType ?? TextInputType.text,
                      // maxLines: maxLine ?? 1,
                      maxLines: 1,
                      style: inputTextStyle ??
                          StyleUtility.inputTextStyle
                              .copyWith(color: ColorUtility.colorFFFFF),
                      textAlignVertical: TextAlignVertical.center,
                      inputFormatters: inputFormatter,
                      enabled: enabled ?? true,
                      validator: validators ?? null,
                      decoration: InputDecoration(
                        floatingLabelBehavior: FloatingLabelBehavior.never,
                        contentPadding:
                            EdgeInsets.only(left: 10.w, top: 2.h, right: 10.w),
                        filled: true,
                        fillColor: fillColor ?? Colors.transparent,
                        hintStyle: hintStyle ?? StyleUtility.hintTextStyle,
                        hintText: hintText,
                        label: Text(hintText),
                        labelStyle: lableStyle ?? StyleUtility.hintTextStyle,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4.r),
                          borderSide: BorderSide(
                              color: ColorUtility.colorFBF8FF
                                  .withValues(alpha: 0.30),
                              width: 1),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: borderDisableTransparent == true
                              ? BorderRadius.circular(6.r)
                              : BorderRadius.circular(10.r),
                          borderSide: borderDisableTransparent == true
                              ? BorderSide.none
                              : BorderSide(
                                  color: ColorUtility.colorFBF8FF
                                      .withValues(alpha: 0.30),
                                  width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4.r),
                          borderSide: borderTransparent == true
                              ? BorderSide.none
                              : BorderSide(
                                  color: ColorUtility.colorFBF8FF
                                      .withValues(alpha: 0.30),
                                  width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4.r),
                          borderSide: BorderSide(
                              color: ColorUtility.colorFBF8FF
                                  .withValues(alpha: 0.30),
                              width: 1),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4.r),
                          borderSide: BorderSide(
                              color: ColorUtility.colorFBF8FF
                                  .withValues(alpha: 0.30),
                              width: 1),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4.r),
                          borderSide: BorderSide(
                            color: ColorUtility.color999999,
                          ),
                        ),
                        suffixIcon: suffixImageShow == false
                            ? null
                            : Icon(
                                Icons.verified,
                                color: Colors.green,
                              ),

                        // suffixIcon: suffixImage != null
                        //     ? SizedBox(
                        //         height: 55.sp,
                        //         child: Padding(
                        //           padding:
                        //               EdgeInsets.symmetric(vertical: 20.sp),
                        //           child: InkWell(
                        //             onTap: onPrefixIconTap,
                        //             child: Image.asset(
                        //               suffixImage!,
                        //               height: 5.h,
                        //               // color: Colors.blue,
                        //             ),
                        //           ),
                        //         ),
                        //       )
                        //     : null,
                        focusColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              )
            : Container(
                // height: 55.sp,
                child: TextFormField(
                  obscureText: obscureTextPass ?? false,
                  controller: controller,
                  textAlign: TextAlign.start,
                  keyboardType: textInputType ?? TextInputType.text,
                  maxLines: maxLine ?? 1,
                  style: StyleUtility.inputTextStyle,
                  textAlignVertical: TextAlignVertical.center,
                  inputFormatters: inputFormatter,
                  readOnly: enabled ?? false,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(
                        left: 20.w, top: 16, bottom: 16, right: 5.w),
                    filled: true,
                    fillColor: Colors.white,
                    hintStyle: hintStyle ?? StyleUtility.hintTextStyle,
                    hintText: hintText,
                    label: labelText ?? null,
                    labelStyle: lableStyle ?? StyleUtility.hintTextStyle,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF,
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF, // focused color
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.color999999,
                      ),
                    ),
                    suffixIcon: obscureTextPass == null ||
                            suffixImageShow == null ||
                            suffixImageShow == false
                        ? null
                        : InkWell(
                            onTap: onPrefixIconTap,
                            child: Icon(
                              obscureTextPass == false
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: Colors.white,
                            )),
                    // suffixIcon: suffixImageShow != null
                    //     ? SizedBox(
                    //         height: 55.sp,
                    //         child: Padding(
                    //           padding: EdgeInsets.symmetric(vertical: 20.sp),
                    //           child: InkWell(
                    //             onTap: onPrefixIconTap,
                    //             child: Image.asset(
                    //               suffixImageShow!,
                    //               height: 5.h,
                    //               // color: Colors.blue,
                    //             ),
                    //           ),
                    //         ),
                    //       )
                    //     : const SizedBox(),
                    focusColor: Colors.white,
                  ),
                ),
              ),
      ],
    );
  }
}
