import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

Widget amountTransferField(TransferController controller) {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Amount",
            style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                fontSize: TextSizeUtility.textSize16.sp,
                fontWeight: FontWeight.w400),
          ),
          Text(
            "Balance: 40.00000 MNT",
            style: StyleUtility.ts14white400Soro
                .copyWith(color: ColorUtility.colorE8E8E8),
          ),
        ],
      ),
      sizedboxheight(5),
      Container(
        alignment: Alignment.center,
        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: controller.amountController,
                textAlign: TextAlign.start,
                maxLines: 1,
                style: StyleUtility.inputTextStyle,
                textAlignVertical: TextAlignVertical.center,
                readOnly: false,
                validator: validateVestingAmountrequired,
                onChanged: (String val) {
                  // controller.maxBtnClick(val);
                },
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                      RegExp(r'^(\d+)?\.?\d{0,2}'))
                ],
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.never,
                  contentPadding:
                      EdgeInsets.only(left: 10.w, top: 2.h, right: 10.w),
                  filled: true,
                  fillColor: Colors.transparent,
                  hintStyle: StyleUtility.hintTextStyle,
                  hintText: AppStrings.hintEnterAmount,
                  labelStyle: StyleUtility.hintTextStyle,
                  suffixIcon: InkWell(
                    onTap: () {
                      //   controller.getAvalibleBalance();
                      // if (apiPeramDouble(controller.balanceAvaliable.value) <=
                      //     0) {
                      //   controller.amountcontroller.clear();
                      //   return;
                      // } else if (apiPeramDouble(
                      //         controller.balanceAvaliable.value) >=
                      //     1500) {
                      //   controller.amountcontroller.text = "1500";
                      // } else {
                      //   controller.amountcontroller.text =
                      //       controller.balanceAvaliable.value;
                      // }

                      // controller.maxBtnClick(controller.amountcontroller.text);
                    },
                    child: Container(
                      width: 83.w,
                      alignment: Alignment.center,
                      padding: EdgeInsets.all(4.0),
                      margin: EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.0),
                        color: ColorUtility.colorFBF8FF,
                      ),
                      child: Text(
                        "Max",
                        style: StyleUtility.ts14white400Soro
                            .copyWith(color: ColorUtility.color0D0D0E),
                      ),
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
                        width: 1),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
                        width: 1),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
                        width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
                        width: 1),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30),
                        width: 1),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(
                      color: ColorUtility.color999999,
                    ),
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
