// ignore_for_file: prefer_const_constructors
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/withdraw/custom_count_down_widget.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdraw_controller.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/checkbox.dart';
import 'package:step_app/widgets/custom_html_widget.dart';
import 'package:step_app/widgets/textfield/textfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';
import '../../../networking/uitil_function.dart';

Widget withdrawContainer(WithdrawController controller) {
  return Form(
    key: controller.formKey,
    child: Container(
      width: getWidth(),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.w),
        gradient: LinearGradient(colors: ColorUtility.borderButtonColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sizedboxheight(10),
          Text(
            "${controller.getWalletName()} Wallet Withdraw",
            style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
              fontSize: 22.sp,
            ),
          ),
          Text(
            "Get your balance in your registered Wallet",
            style: StyleUtility.ts14white400Soro.copyWith(
              color: ColorUtility.color999999,
            ),
          ),
          sizedboxheight(25),
          withdrawAddress(controller),
          sizedboxheight(25),
          amountField(controller),
          sizedboxheight(15),
          text(
            CommonMethod.deviceTypeIsIos()
                ? "Withdrawal Deduction: 4%"
                : "Withdraw Fee 4%",
          ),
          sizedboxheight(7),
          text(
            CommonMethod.deviceTypeIsIos()
                ? "Burning Deduction: 1%"
                : "Burning Fee 1%",
          ),
          sizedboxheight(7),
          Obx(
            () => text("You will get : ${controller.receivedAmount.value} ${AppStrings.coinName}"),
          ),
          sizedboxheight(20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              checkboxCustom(controller.termCondCheckBox),
              SizedBox(width: 2.w),
              Expanded(
                child: RichText(
                  textAlign: TextAlign.start,
                  text: TextSpan(
                    text: "I Agree To ",
                    style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize13.sp,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: "Terms & Conditions",
                        style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize13.sp,
                          decoration: TextDecoration.underline,
                          color: ColorUtility.color5C65E1,
                          decorationColor: ColorUtility.color5C65E1,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Routes.termConditionSignupWebViewScreen();
                          },
                      ),
                    ],
                  ),
                ),
              ),
              sizedboxWidth(25.w),
            ],
          ),
          sizedboxheight(20),
          withdrawBtn(controller),
          sizedboxheight(10),
          if (controller.withdrawalInfo.value.showTimer == true)
            Wrap(
              children: [
                Text(
                  "Next Withdrawal Available In : ",
                  style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                    fontSize: TextSizeUtility.textSize14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                CustomCountDownWidget(
                  endTime: controller.withdrawalInfo.value.timeDuration != null
                      ? DateTime.parse(
                          controller.withdrawalInfo.value.timeDuration!,
                        )
                      : DateTime.now().add(Duration(days: 1)),
                  textStyle: TextStyle(
                    color: Colors.blue,
                    fontSize: TextSizeUtility.textSize14.sp,
                  ),
                  onEnd: () async {
                    Get.back();
                  },
                ),
              ],
            ),
          SizedBox(height: 10.h),
          textNote(controller),
        ],
      ),
    ),
  );
}

Widget withdrawAddress(WithdrawController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      SimpleTextField(
        controller: controller.withdrawAddressController,
        readOnly: true,
        hintText: AppStrings.hintEnterWalletAddress,
        inputTextHeader: "Withdraw Address",
        inputTextStyle: StyleUtility.inputTextStyle.copyWith(
          fontSize: TextSizeUtility.textSize10.sp,
        ),
        maxLine: 2,
      ),
      sizedboxheight(5),
    ],
  );
}

Widget amountField(WithdrawController controller) {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            CommonMethod.deviceTypeIsIos() ? AppStrings.coinName : "Amount",
            style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
              fontSize: TextSizeUtility.textSize16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            "Balance: ${controller.balanceAvaliable.value} ${AppStrings.coinName}",
            style: StyleUtility.ts14white400Soro.copyWith(
              color: ColorUtility.colorE8E8E8,
            ),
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
                controller: controller.amountcontroller,
                textAlign: TextAlign.start,
                maxLines: 1,
                style: StyleUtility.inputTextStyle,
                textAlignVertical: TextAlignVertical.center,
                readOnly: false,
                validator: validateWithdrawAmountrequired,
                onChanged: (String val) {
                  controller.maxBtnClick(val);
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
                    onTap: () {
                      if (apiPeramDouble(controller.balanceAvaliable.value) <=
                          0) {
                        controller.amountcontroller.clear();
                        return;
                      } else if (apiPeramDouble(
                            controller.balanceAvaliable.value,
                          ) >=
                          apiPeramInt(
                            controller
                                .withdrawalInfo
                                .value
                                .maxWithdrawalLimit,
                          )) {
                        controller.amountcontroller.text = "${apiPeramInt(
                          controller
                              .withdrawalInfo
                              .value
                              .maxWithdrawalLimit,
                        )}";
                      } else {
                        controller.amountcontroller.text =
                            controller.balanceAvaliable.value;
                      }

                      controller.maxBtnClick(controller.amountcontroller.text);
                    },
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

Widget text(text) {
  return Align(
    alignment: Alignment.centerLeft,
    child: Text(
      text,
      style: StyleUtility.ts14white400Soro.copyWith(
        color: ColorUtility.color999999,
      ),
    ),
  );
}

Widget withdrawBtn(WithdrawController controller) {
  return Obx(
    () => CustomButton(
      onTap: () {
        if (controller.withdrawalInfo.value.showTimer == false &&
            controller.withdrawalInfo.value.isWithdrawAllow == true) {
          controller.withdrawBtnClick();
        }
      },
      isLoading: controller.isWithdrawLoading.value,
      buttonText: AppStrings.buttonWithdraw,
      buttonType:
          controller.withdrawalInfo.value.showTimer == true ||
              controller.withdrawalInfo.value.isWithdrawAllow == false
          ? ButtonType.disableType
          : null,
    ),
  );
}

Widget textNote(WithdrawController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        controller.withdrawalInfo.value.note ?? "",
        style: StyleUtility.soraSemiBoldWhiteTextStyle.copyWith(
          fontSize: TextSizeUtility.textSize14.sp,
        ),
      ),
      sizedboxheight(2),
      CustomHtmlWidget(
        data: controller.withdrawalInfo.value.withdrawalLimitMsg ?? "",
      ),
    ],
  );
}
