import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

import '../../../../../networking/uitil_function.dart';
import '../../../../../utilities/app_strings.dart';
import '../../../../../utilities/color_utility.dart';
import '../migrate_controller.dart';

class AmountInputField extends StatelessWidget {
  final MigrateController controller;

  const AmountInputField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Amount",
          style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
            fontSize: TextSizeUtility.textSize16.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 5.h),
        Container(
          alignment: Alignment.center,
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.amountcontroller,
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  style: StyleUtility.inputTextStyle,
                  textAlignVertical: TextAlignVertical.center,
                  readOnly: true,
                  validator: validateWithdrawAmountrequired,
                  onChanged: (String val) {},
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
                    hintText: AppStrings.hintEnterAmount,
                    labelStyle: StyleUtility.hintTextStyle,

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
