// ignore_for_file: prefer_const_constructors, prefer_const_constructors_in_immutables, prefer_typing_uninitialized_variables, annotate_overrides, use_key_in_widget_constructors, overridden_field, overridden_fields, must_be_immutable, prefer_if_null_operators
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class Button extends StatelessWidget {
  final VoidCallback onPressed;
  final buttonName;
  final Key? key;
  bool isLoading;
  final borderRadius;
  final double? btnWidth;
  final double? btnHeight;
  // final Color? btnColor;
  final Color? btnColorGradientUp;
  final Color? btnColorGradientdown;
  final Color? borderColor;
  final Color? textColor;
  final imageAsset;
  final double? elevation;
  final double? btnfontsize;
  final btnstyle;
  final bool isSmallBtn;
  final bool isSqureBtn;

  Button({
    this.buttonName,
    required this.onPressed,
    this.borderRadius,
    this.btnWidth,
    this.btnHeight,
    // this.btnColor,
    this.btnColorGradientUp,
    this.btnColorGradientdown,
    this.borderColor,
    this.textColor,
    this.key,
    this.imageAsset,
    this.elevation,
    this.btnstyle,
    this.btnfontsize,
    this.isLoading = false,
    this.isSmallBtn = false,
    this.isSqureBtn = false,
  });
  @override
  Widget build(BuildContext context) {
    double btnHeightFinal = btnHeight != null
        ? btnHeight!
        : isSmallBtn
            ? getHeight(0.041)
            : TextSizeUtility.buttonHeight;

    return Material(
      elevation: elevation ?? 0,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ??
            BorderRadius.circular(
                isSmallBtn ? 3.sp : TextSizeUtility.btnBorderRadius),
        side: BorderSide(color: borderColor ?? Colors.transparent),
      ),
      child: Container(
        height: btnHeightFinal,
        width: isSqureBtn
            ? btnHeightFinal
            : btnWidth != null
                ? btnWidth
                : isSmallBtn
                    ? getWidth(0.235)
                    : getWidth(),
        decoration: BoxDecoration(
            borderRadius: borderRadius ??
                BorderRadius.circular(
                    isSmallBtn ? 3.sp : TextSizeUtility.btnBorderRadius),
            // color: isLoading
            //     ? btnColor ?? ColorUtility.color5C65E1
            //     : btnColor ?? ColorUtility.color5C65E1,
            gradient: LinearGradient(
              colors: isLoading
                  ? ColorUtility.blueGradientColorDisable
                  : ColorUtility.blueGradientColor,
            )),
        child: MaterialButton(
          padding: EdgeInsets.all(0),
          splashColor: Colors.grey,
          hoverColor: Colors.black26,
          key: key,
          onPressed: isLoading ? null : onPressed,
          child: imageAsset == null
              ? btnname(context, btnHeightFinal)
              : buttonName == null
                  ? prefiximage(btnHeightFinal)
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        prefiximage(btnHeightFinal),
                        sizedboxWidth(5.w),
                        btnname(context, btnHeightFinal)
                      ],
                    ),
        ),
      ),
    );
  }

  Widget prefiximage(double btnHeight) {
    return SizedBox(
      width: btnHeight / 1.5,
      height: btnHeight / 1.5,
      child: imageAsset,
    );
  }

  Widget btnname(context, btnHeightFinal) {
    return isLoading
        ? buttonlodingtext(btnHeightFinal)
        : btnNameText('$buttonName');
  }

  Widget buttonlodingtext(double btnHeightFinal) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: isSmallBtn ? btnHeightFinal / 2.5 : btnHeightFinal / 2,
          height: isSmallBtn ? btnHeightFinal / 2.5 : btnHeightFinal / 2,
          child: CircularProgressIndicator(
            color: ColorUtility.colorC8219C,
            strokeWidth: isSmallBtn ? 1.sp : 3.sp,
          ),
        ),
        sizedboxWidth(10.w),
        btnNameText('$buttonName...')
      ],
    );
  }

  Widget btnNameText(String btnName) {
    return Text(btnName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: btnstyle ?? buttonTextstyle());
  }

  // TextStyle buttonTextstyle() {
  //   return ts14White500()
  //       .copyWith(fontSize: isSmallBtn ? fs11 : btnfontsize, color: textColor);
  // }
  TextStyle buttonTextstyle() {
    return StyleUtility.soraRegularWhiteTextStyle.copyWith(
        fontSize:
            isSmallBtn ? 11.sp : btnfontsize ?? TextSizeUtility.textSize16.sp);
  }
}
