// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/deposit_model.dart';
import 'package:step_app/screens/drawer_menu/deposit/deposit_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

Widget depositContainer(DepositController controller) {
  return Container(
      // height: 551.h,
      width: getWidth(),
      padding: EdgeInsets.all(10.w),
      // margin: EdgeInsets.all(6.w) ,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.w),
          gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
      child: Form(
        key: controller.formKey,
        child: Column(children: [
          sizedboxheight(10),
          Text(
            "Deposit",
            style: StyleUtility.ts24white400SoroFBF8FF,
          ),
          Text(
            "Deposit your MNT from metamask account",
            style: StyleUtility.ts14white400Soro
                .copyWith(color: ColorUtility.color999999),
          ),
          sizedboxheight(25),
          // ownerAddress(controller),
          // sizedboxheight(25),
          // connectedAddress(controller),
          // sizedboxheight(25),
          // amountField(controller),
          // sizedboxheight(20),
          depositBtn(controller),
          sizedboxheight(10),
        ]),
      ));
}

Widget ownerAddress(DepositController controller) {
  return SimpleTextField(
    controller: controller.ownerAddressController,
    hintText: 'Enter  address',
    inputTextHeader: "Owner Address",
    validators: validateAddressWallet,
  );
}

Widget connectedAddress(DepositController controller) {
  return SimpleTextField(
    controller: controller.connectedAddressController,
    hintText: 'Enter  address',
    inputTextHeader: "Connected Address",
    validators: validateAddressWallet,
  );
}

Widget amountField(DepositController controller) {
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
            "Balance: 0.00 MNT",
            style: StyleUtility.ts14white400Soro
                .copyWith(color: ColorUtility.colorE8E8E8),
          ),
        ],
      ),
      sizedboxheight(5),
      Container(
        height: 44,
        alignment: Alignment.center,
        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: controller.amountcontroller,
                textAlign: TextAlign.start,
                // keyboardType: TextInputType.text,
                maxLines: 1,
                style: StyleUtility.inputTextStyle,
                textAlignVertical: TextAlignVertical.center,
                readOnly: false,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                      RegExp(r'^(\d+)?\.?\d{0,2}'))
                ],
                validator: validaterequired,
                decoration: InputDecoration(
                  floatingLabelBehavior: FloatingLabelBehavior.never,
                  contentPadding:
                      EdgeInsets.only(left: 10.w, top: 2.h, right: 10.w),
                  filled: true,
                  fillColor: Colors.transparent,
                  hintStyle: StyleUtility.hintTextStyle,
                  hintText: "Enter amount",
                  // label: Text(hintText),
                  labelStyle: StyleUtility.hintTextStyle,
                  suffixIcon: InkWell(
                    onTap: () {},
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

Widget depositBtn(DepositController controller) {
  return CustomButton(
    buttonText: "Deposit",
    buttonType: ButtonType.disableType,
    onTap: () {
      // controller.depositBtnClick();
    },
  );
}

Widget depositHistory(DepositController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Deposit History",
        style: StyleUtility.ts16white400SoroFBF8FF,
      ),
      sizedboxheight(10),
      Obx(() => controller.isLoading.value
          ? circleProgressIndCustom(topPadding: 20.h)
          : controller.dipositHistoryList.isEmpty
              ? noDataFound(topPadding: 20.h)
              : ListView.builder(
                  itemCount: controller.dipositHistoryList.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, i) {
                    DepositHistoryModel data = controller.dipositHistoryList[i];
                    return Container(
                      padding: EdgeInsets.all(12.0),
                      margin: EdgeInsets.only(top: 20.0),
                      decoration: BoxDecoration(
                          border:
                              Border.all(color: Colors.white.withOpacity(0.2)),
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
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.color999999,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  Text(
                                    "${data.amount} MNT",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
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
                                    "Hash",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.color999999,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  // Text(
                                  //   getFormattedText(data.txHash),

                                  //   // overflow: TextOverflow.ellipsis,
                                  //   style: StyleUtility
                                  //       .soraRegular2F3034TextStyle
                                  //       .copyWith(
                                  //           color: ColorUtility.colorFBF8FF,
                                  //           fontSize:
                                  //               TextSizeUtility.textSize14.sp),
                                  // ),
                                  Row(
                                    children: [
                                      Text(
                                        getFormattedText(data.txHash),
                                        style: StyleUtility
                                            .soraRegular2F3034TextStyle
                                            .copyWith(
                                                color: ColorUtility.colorFBF8FF,
                                                fontSize: TextSizeUtility
                                                    .textSize14.sp),
                                      ),
                                      sizedboxWidth(3),
                                      GestureDetector(
                                          onTap: () async {
                                            await Clipboard.setData(
                                                ClipboardData(
                                                    text: data.txHash));
                                            // showToast("Copied ${data.txHash}",
                                            //     color: Colors.green);
                                            AppNotifier.showSuccessSnackBar(message:"Copied ${data.txHash}");
                                            // copied successfully
                                          },
                                          child: Icon(
                                            Icons.copy,
                                            size: 18.sp,
                                            color: ColorUtility.colorFFFFF,
                                          ))
                                    ],
                                  ),
                                ],
                              ),

                              // Column(
                              //   crossAxisAlignment: CrossAxisAlignment.end,
                              //   children: [
                              //     Text(
                              //       "Has",
                              //       style: StyleUtility
                              //           .soraRegular2F3034TextStyle
                              //           .copyWith(
                              //               color: ColorUtility.color999999,
                              //               fontSize:
                              //                   TextSizeUtility.textSize12.sp),
                              //     ),
                              //     Text(
                              //       data.txHash,
                              //       style: StyleUtility
                              //           .soraRegular2F3034TextStyle
                              //           .copyWith(
                              //               color: ColorUtility.colorFBF8FF,
                              //               fontSize:
                              //                   TextSizeUtility.textSize14.sp),
                              //     ),
                              //   ],
                              // )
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
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.color999999,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  Text(
                                    data.timestamp,
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.colorFBF8FF,
                                            fontSize:
                                                TextSizeUtility.textSize14.sp),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Wallet Address",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.color999999,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        getFormattedText(data.walletAddress),
                                        style: StyleUtility
                                            .soraRegular2F3034TextStyle
                                            .copyWith(
                                                color: ColorUtility.colorFBF8FF,
                                                fontSize: TextSizeUtility
                                                    .textSize14.sp),
                                      ),
                                      sizedboxWidth(3),
                                      GestureDetector(
                                          onTap: () async {
                                            await Clipboard.setData(
                                                ClipboardData(
                                                    text: data.walletAddress));
                                            // showToast(
                                            //     "Copied ${data.walletAddress}",
                                            //     color: Colors.green);
                                            AppNotifier.showSuccessSnackBar(message:"Copied ${data.walletAddress}");
                                            // copied successfully
                                          },
                                          child: Icon(
                                            Icons.copy,
                                            size: 18.sp,
                                            color: ColorUtility.colorFFFFF,
                                          ))
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Divider(
                            color: ColorUtility.color999999.withOpacity(0.20),
                          ),
                        ],
                      ),
                    );
                  })),
    ],
  );
}
