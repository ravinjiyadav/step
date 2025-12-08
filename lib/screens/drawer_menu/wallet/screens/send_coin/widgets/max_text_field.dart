import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:flutter/services.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class MaxTextField extends StatelessWidget {
  final String headingPrefixTitle;
  final String headingSuffixTitle;
  final TextEditingController amountController;
  final VoidCallback onMaxClick;
  final ValueChanged onChange;

  const MaxTextField({
    super.key,
    required this.headingPrefixTitle,
    required this.headingSuffixTitle,
    required this.amountController,
    required this.onMaxClick,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              headingPrefixTitle,
              style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                fontSize: TextSizeUtility.textSize16.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            Text(
              headingSuffixTitle,
              style: StyleUtility.ts14white400Soro.copyWith(
                color: ColorUtility.colorE8E8E8,
              ),
            ),
          ],
        ),

        SizedBox(height: 5.h),
        Container(
          alignment: Alignment.center,
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: amountController,
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  style: StyleUtility.inputTextStyle,
                  textAlignVertical: TextAlignVertical.center,
                  readOnly: false,
                  validator: validateWithdrawAmountrequired,
                  onChanged: (String val) {
                    //  controller.maxBtnClick(val);
                    onChange.call(val);
                  },
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^(\d+)?\.?\d{0,2}'),
                    ),
                  ],
                  decoration: InputDecoration(
                    floatingLabelBehavior: FloatingLabelBehavior.never,
                    contentPadding: EdgeInsets.only(
                      left: 10.w,
                      top: 2.h,
                      right: 10.w,
                    ),
                    filled: true,
                    fillColor: Colors.transparent,
                    hintStyle: StyleUtility.hintTextStyle,
                    hintText: CommonMethod.deviceTypeIsIos()
                        ? "Enter ${AppStrings.coinName}"
                        : "Enter Amount",
                    labelStyle: StyleUtility.hintTextStyle,
                    suffixIcon: InkWell(
                      onTap: onMaxClick,
                      child: Container(
                        width: 83.w,
                        height: 20.h,
                        alignment: Alignment.center,
                        padding: EdgeInsets.all(4.w),
                        margin: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.0),
                          color: ColorUtility.colorFBF8FF,
                        ),
                        child: Text(
                          "Max",
                          style: StyleUtility.ts14white400Soro.copyWith(
                            color: ColorUtility.color0D0D0E,
                          ),
                        ),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
                        width: 1,
                      ),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
                        width: 1,
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4.r),
                      borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
                        width: 1,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4.r),
                      borderSide: BorderSide(color: ColorUtility.color999999),
                    ),
                    focusColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
