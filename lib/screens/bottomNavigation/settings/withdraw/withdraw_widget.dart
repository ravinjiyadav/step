// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/withdraw_model.dart';
import 'package:step_app/screens/bottomNavigation/settings/withdraw/withdraw_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

Widget withdrawContainer(WithdrawController controller) {
  return Form(
    key: controller.formKey,
    child: Container(
        // height: 551.h,
        width: getWidth(),
        padding: EdgeInsets.all(10.w),
        // margin: EdgeInsets.all(6.w) ,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.w),
            gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
        child: Column(children: [
          sizedboxheight(10),
          Text(
            "Withdraw",
            style: StyleUtility.ts24white400SoroFBF8FF,
          ),
          Text(
            "Get your balance in your registered Wallet",
            style: StyleUtility.ts14white400Soro
                .copyWith(color: ColorUtility.color999999),
          ),
          sizedboxheight(25),
          withdrawAddress(controller),
          sizedboxheight(25),
          amountField(controller),
          sizedboxheight(15),
          text("Withdraw Fee 2%"),
          sizedboxheight(7),
          text("Tax Fee 1%"),
          sizedboxheight(7),
          Obx(
            () => text("You will get : ${controller.recievedAmount.value} MNT"),
          ),
          sizedboxheight(20),
          withdrawBtn(controller),
          sizedboxheight(10),
          textNote()
        ])),
  );
}

Widget withdrawAddress(WithdrawController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      SimpleTextField(
        controller: controller.withdrawAddressController,
        readOnly: true,

        hintText: 'Enter Wallet Address',
        inputTextHeader: "Withdraw Address",
        // validators: validateAddressWallet,
      ),
      sizedboxheight(5),
      // GestureDetector(
      //     onTap: () async {
      //       await Clipboard.setData(
      //           ClipboardData(text: controller.withdrawAddressController.text));
      //       showToast("Copied ${controller.withdrawAddressController.text}",
      //           color: Colors.green);
      //       // copied successfully
      //     },
      //     child: Container(
      //       padding: EdgeInsets.all(6.w),
      //       color: ColorUtility.colorF1E3FF,
      //       child: Text(
      //         "Wallet Address Copy",
      //         style: StyleUtility.ts14white400Soro
      //             .copyWith(color: ColorUtility.color0D0D0E),
      //       ),
      //     ))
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
            "Amount",
            style: StyleUtility.ts14white400Soro
                .copyWith(color: ColorUtility.colorE8E8E8),
          ),
          Text(
            "Balance: ${controller.withdrawStatisticsMap.value.mainBalance} MNT",
            style: StyleUtility.ts14white400Soro
                .copyWith(color: ColorUtility.colorE8E8E8),
          ),
        ],
      ),
      sizedboxheight(5),
      Container(
        // height: 44,
        alignment: Alignment.center,
        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: controller.amountcontroller,
                textAlign: TextAlign.start,
                // keyboardType: TextInputType.number,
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
                      RegExp(r'^(\d+)?\.?\d{0,2}'))
                ],
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.never,
                  contentPadding:
                      EdgeInsets.only(left: 10.w, top: 2.h, right: 10.w),
                  filled: true,
                  fillColor: Colors.transparent,
                  hintStyle: StyleUtility.hintTextStyle,
                  hintText: "Enter Amount",
                  // label: Text(hintText),
                  labelStyle: StyleUtility.hintTextStyle,

                  suffixIcon: InkWell(
                    onTap: () {
                      controller.amountcontroller.text =
                          controller.withdrawStatisticsMap.value.mainBalance;
                      controller.maxBtnClick(controller.amountcontroller.text);
                    },
                    child: Container(
                      width: 83.w,
                      height: 20.h,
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
                        color: ColorUtility.colorFBF8FF.withOpacity(0.30),
                        width: 1),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withOpacity(0.30),
                        width: 1),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withOpacity(0.30),
                        width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withOpacity(0.30),
                        width: 1),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: BorderSide(
                        color: ColorUtility.colorFBF8FF.withOpacity(0.30),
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

Widget text(text) {
  return Align(
    alignment: Alignment.centerLeft,
    child: Text(
      text,
      style: StyleUtility.ts14white400Soro
          .copyWith(color: ColorUtility.color999999),
    ),
  );
}

Widget withdrawBtn(WithdrawController controller) {
  return Obx(() => Button(
        onPressed: () {
          controller.withdrawBtnClick();
        },
        buttonName: "Withdraw",
        borderRadius: BorderRadius.circular(8.0),
        isLoading: controller.isWithdrawLoading.value,
      ));
}

Widget textNote() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Note: Withdrawal requests will be approved at 12 PM and 7 PM Everyday.",
        style: StyleUtility.ts12white400Soro
            .copyWith(color: ColorUtility.color999999),
      ),
      sizedboxheight(10),
      Text(
        "Daily Withdrawal Limit : 1500 MNT",
        style: StyleUtility.ts12white400Soro
            .copyWith(color: ColorUtility.color999999),
      ),
    ],
  );
}

Widget withdrawHistory(List<WithdrawHistoryModel> dataList) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Wallet Transactions",
        style: StyleUtility.ts16white400SoroFBF8FF,
      ),
      sizedboxheight(10),
      dataList.isEmpty
          ? noDataFound(topPadding: 20.h)
          : ListView.builder(
              itemCount: dataList.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, i) {
                WithdrawHistoryModel data = dataList[i];
                return Container(
                  padding: EdgeInsets.all(12.0),
                  margin: EdgeInsets.only(top: 20.0),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                      borderRadius: BorderRadius.circular(8.0),
                      gradient: LinearGradient(
                          colors: ColorUtility.borderButtonColor)),
                  child: Column(
                    children: [
                      sizedboxheight(10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Amount",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.color999999,
                                        fontSize:
                                            TextSizeUtility.textSize12.sp),
                              ),
                              SizedBox(
                                height: 7.h,
                              ),
                              Text(
                                "${data.usdAmount} MNT",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.colorFBF8FF,
                                        fontSize:
                                            TextSizeUtility.textSize14.sp),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "Status",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.color999999,
                                        fontSize:
                                            TextSizeUtility.textSize12.sp),
                              ),
                              SizedBox(
                                height: 7.h,
                              ),
                              Text(
                                data.status,
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.colorFBF8FF,
                                        fontSize:
                                            TextSizeUtility.textSize14.sp),
                              ),
                            ],
                          )
                        ],
                      ),
                      Divider(
                        color: ColorUtility.color999999.withOpacity(0.20),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Date",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.color999999,
                                        fontSize:
                                            TextSizeUtility.textSize12.sp),
                              ),
                              SizedBox(
                                height: 7.h,
                              ),
                              Text(
                                data.time,
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.colorFBF8FF,
                                        fontSize:
                                            TextSizeUtility.textSize14.sp),
                              ),
                            ],
                          ),
                          data.status.toLowerCase() == 'rejected' ||
                                  data.status.toLowerCase() == 'pending'
                              ? Container()
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Approve date",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.color999999,
                                              fontSize: TextSizeUtility
                                                  .textSize12.sp),
                                    ),
                                    SizedBox(
                                      height: 7.h,
                                    ),
                                    Text(
                                      data.approvedDate,
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.colorFBF8FF,
                                              fontSize: TextSizeUtility
                                                  .textSize14.sp),
                                    ),
                                  ],
                                )
                        ],
                      ),
                      Divider(
                        color: ColorUtility.color999999.withOpacity(0.20),
                      ),
                    ],
                  ),
                );
              }),
    ],
  );
}
