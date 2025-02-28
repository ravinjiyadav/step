// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/withdraw/custom_count_down_widget.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdraw_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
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
            gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
          // dropdownWalletTypeWithdraw(controller),
          //  walletType(controller),
          // sizedboxheight(25),
          withdrawAddress(controller),
          sizedboxheight(25),
          amountField(controller),
          sizedboxheight(15),
          // text("Withdraw Fee 2%"),
          text("Withdraw Fee 4%"),
          sizedboxheight(7),
          // text("Tax Fee 1%"),
          text("Burning Fee 1%"),
          sizedboxheight(7),
          Obx(
            () => text("You will get : ${controller.recievedAmount.value} MNT"),
          ),
          sizedboxheight(20),
          withdrawBtn(controller),
          sizedboxheight(10),

          if (controller.withdrawTimeData.showTimer == true)
            Wrap(
              children: [
                Text(
                  "Next Withdrawal Available In : ",
                  style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize14.sp,
                      fontWeight: FontWeight.w400),
                ),
                CustomCountDownWidget(
                  endTime: controller.withdrawTimeData.timeDuration != null
                      ? DateTime.parse(
                          controller.withdrawTimeData.timeDuration!)
                      : DateTime.now().add(Duration(days: 1)),
                  textStyle: TextStyle(
                    color: Colors.blue,
                    fontSize: TextSizeUtility.textSize14.sp,
                  ),
                  onEnd: () async {
                    Get.back();
                  },
                )
              ],
            ),

          SizedBox(
            height: 10.h,
          ),
          textNote(controller)
        ])),
  );
}

//
// Widget dropdownWalletTypeWithdraw(WithdrawController controller) {
//   return Obx(() => SizedBox(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Wallet Type",
//               style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//                   fontSize: TextSizeUtility.textSize16.sp,
//                   fontWeight: FontWeight.w400),
//             ),
//             sizedboxheight(5),
//             Container(
//               width: getWidth(),
//               height: 48,
//               decoration: BoxDecoration(
//                   border: borderCustom(
//                       color: ColorUtility.colorFBF8FF .withValues(alpha:0.30),
//                       width: 1),
//                   borderRadius: BorderRadius.circular(4.r)),
//               child: Center(
//                 child: DropdownButton2(
//                   // isDense: true,
//                   isExpanded: true,
//                   buttonStyleData: ButtonStyleData(
//                       padding: EdgeInsets.only(left: 0.w, right: 8.w)),
//                   alignment: AlignmentDirectional.centerStart,
//                   barrierColor: ColorUtility.color0D0D0E .withValues(alpha:0.1),
//                   // dropdownColor: ColorUtility.color0D0D0E,
//                   // itemHeight: 50,
//                   // iconEnabledColor: ColorUtility.colorFBF8FF,
//                   // menuMaxHeight: getHeight(0.5),
//                   iconStyleData: IconStyleData(
//                       icon: Icon(Icons.keyboard_arrow_down_outlined),
//                       iconEnabledColor: Colors.white),
//                   underline: Container(height: 0, color: Colors.transparent),
//                   // borderRadius: borderRadiuscircular(8.r),
//                   // elevation: 0,
//                   // padding: EdgeInsets.only(
//                   //   right: 8.w,
//                   // ),
//                   value: controller.dropdownWalletTypeSelect.value,
//                   // icon: const Icon(Icons.keyboard_arrow_down),
//                   dropdownStyleData: DropdownStyleData(
//                       elevation: 0,
//                       decoration:
//                           BoxDecoration(color: ColorUtility.color0D0D0E)),
//                   items: controller.dropdownWallatTypeList
//                       .map((DropdownModel dropdownModel) {
//                     return DropdownMenuItem(
//                         value: dropdownModel,
//                         child: Text(
//                           dropdownModel.name,
//                           // overflow: TextOverflow.ellipsis,
//                           style: StyleUtility.soraRegularWhiteTextStyle
//                               .copyWith(
//                                   fontSize: TextSizeUtility.textSize16.sp,
//                                   fontWeight: FontWeight.w400),
//                         ));
//                   }).toList(),
//                   onChanged: (dropdownModel) {
//                     if (dropdownModel == null) return;
//                     controller.dropdownWalletTypeSelect.value = dropdownModel;
//
//                     controller.dropdownToggel();
//                   },
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ));
// }

Widget walletType(WithdrawController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      SimpleTextField(
        controller: controller.walletTypeController,
        readOnly: true,
        hintText: '',
        inputTextHeader: "Wallet Type",
      ),
      sizedboxheight(5),
    ],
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
            style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                fontSize: TextSizeUtility.textSize16.sp,
                fontWeight: FontWeight.w400),
          ),
          Text(
            "Balance: ${controller.balanceAvaliable.value} MNT",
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
                  hintText: AppStrings.hintEnterAmount,
                  // label: Text(hintText),
                  labelStyle: StyleUtility.hintTextStyle,

                  suffixIcon: InkWell(
                    onTap: () {
                      controller.getAvalibleBalance();
                      if (apiPeramDouble(controller.balanceAvaliable.value) <=
                          0) {
                        controller.amountcontroller.clear();
                        return;
                      } else if (apiPeramDouble(
                              controller.balanceAvaliable.value) >=
                          1500) {
                        controller.amountcontroller.text = "1500";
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
  return Obx(() =>

      // Button(
      //   onPressed: () {
      //     controller.withdrawBtnClick();
      //   },
      //   buttonName: AppStrings.buttonWithdraw,
      //   borderRadius: BorderRadius.circular(8.0),
      //   isLoading: controller.isWithdrawLoading.value,
      // )

      CustomButton(
        onTap: () {
          if (controller.withdrawTimeData.showTimer == false) {
            controller.withdrawBtnClick();
          }
        },
        isLoading: controller.isWithdrawLoading.value,
        buttonText: AppStrings.buttonWithdraw,
        buttonType: controller.withdrawTimeData.showTimer == true
            ? ButtonType.disableType
            : null,
      ));
}

Widget textNote(WithdrawController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        // "Note: Withdrawal requests will be approved within 24 to 48 Hours.",
        controller.withdrawTimeData.note ?? "",
        style: StyleUtility.ts12white400Soro
            .copyWith(color: ColorUtility.color999999),
      ),
      sizedboxheight(10),
      Text(
        // "Daily Withdrawal Limit : 1500 MNT",
        controller.withdrawTimeData.withdrwalLimit ?? "",
        style: StyleUtility.ts12white400Soro
            .copyWith(color: ColorUtility.color999999),
      ),
    ],
  );
}

// history
// Widget withdrawHistory(List<WithdrawHistoryModel> dataList) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         "Withdraw History",
//         style: StyleUtility.ts16white400SoroFBF8FF,
//       ),
//       sizedboxheight(10),
//       dataList.isEmpty
//           ? noDataFound(topPadding: 20.h)
//           : ListView.builder(
//               itemCount: dataList.length,
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemBuilder: (context, i) {
//                 WithdrawHistoryModel data = dataList[i];
//                 return Container(
//                   padding: EdgeInsets.all(12.0),
//                   margin: EdgeInsets.only(top: 20.0),
//                   decoration: BoxDecoration(
//                       border: Border.all(
//                           color: Colors.white.withValues(alpha: 0.2)),
//                       borderRadius: BorderRadius.circular(8.0),
//                       gradient: LinearGradient(
//                           colors: ColorUtility.borderButtonColor)),
//                   child: Column(
//                     children: [
//                       sizedboxheight(10),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Amount",
//                                 style: StyleUtility.soraRegular2F3034TextStyle
//                                     .copyWith(
//                                         color: ColorUtility.color999999,
//                                         fontSize:
//                                             TextSizeUtility.textSize12.sp),
//                               ),
//                               SizedBox(
//                                 height: 7.h,
//                               ),
//                               Text(
//                                 "${data.usdAmount} MNT",
//                                 style: StyleUtility.soraRegular2F3034TextStyle
//                                     .copyWith(
//                                         color: ColorUtility.colorFBF8FF,
//                                         fontSize:
//                                             TextSizeUtility.textSize14.sp),
//                               ),
//                             ],
//                           ),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.end,
//                             children: [
//                               Text(
//                                 "Status",
//                                 style: StyleUtility.soraRegular2F3034TextStyle
//                                     .copyWith(
//                                         color: ColorUtility.color999999,
//                                         fontSize:
//                                             TextSizeUtility.textSize12.sp),
//                               ),
//                               SizedBox(
//                                 height: 7.h,
//                               ),
//                               Text(
//                                 data.status,
//                                 style: StyleUtility.soraRegular2F3034TextStyle
//                                     .copyWith(
//                                         color: data.status == "Approved"
//                                             ? ColorUtility.color20CA3B
//                                             : data.status == "Pending"
//                                                 ? ColorUtility.colorFFEE58
//                                                 : ColorUtility.colorFC2E2E,
//                                         fontSize:
//                                             TextSizeUtility.textSize14.sp),
//                               ),
//                             ],
//                           )
//                         ],
//                       ),
//                       Divider(
//                         color: ColorUtility.color999999.withValues(alpha: 0.20),
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Date",
//                                 style: StyleUtility.soraRegular2F3034TextStyle
//                                     .copyWith(
//                                         color: ColorUtility.color999999,
//                                         fontSize:
//                                             TextSizeUtility.textSize12.sp),
//                               ),
//                               SizedBox(
//                                 height: 7.h,
//                               ),
//                               Text(
//                                 data.time,
//                                 style: StyleUtility.soraRegular2F3034TextStyle
//                                     .copyWith(
//                                         color: ColorUtility.colorFBF8FF,
//                                         fontSize:
//                                             TextSizeUtility.textSize14.sp),
//                               ),
//                             ],
//                           ),
//                           data.status.toLowerCase() == 'rejected' ||
//                                   data.status.toLowerCase() == 'pending'
//                               ? Container()
//                               : Column(
//                                   crossAxisAlignment: CrossAxisAlignment.end,
//                                   children: [
//                                     Text(
//                                       "Approved Date",
//                                       style: StyleUtility
//                                           .soraRegular2F3034TextStyle
//                                           .copyWith(
//                                               color: ColorUtility.color999999,
//                                               fontSize: TextSizeUtility
//                                                   .textSize12.sp),
//                                     ),
//                                     SizedBox(
//                                       height: 7.h,
//                                     ),
//                                     Text(
//                                       data.approvedDate,
//                                       style: StyleUtility
//                                           .soraRegular2F3034TextStyle
//                                           .copyWith(
//                                               color: ColorUtility.colorFBF8FF,
//                                               fontSize: TextSizeUtility
//                                                   .textSize14.sp),
//                                     ),
//                                   ],
//                                 )
//                         ],
//                       ),
//                       // Divider(
//                       //   color: ColorUtility.color999999 .withValues(alpha:0.20),
//                       // ),
//                       // Row(
//                       //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       //   children: [
//                       //     Column(
//                       //       crossAxisAlignment: CrossAxisAlignment.start,
//                       //       children: [
//                       //         Text(
//                       //           "Wallet Type",
//                       //           style: StyleUtility.soraRegular2F3034TextStyle
//                       //               .copyWith(
//                       //                   color: ColorUtility.color999999,
//                       //                   fontSize:
//                       //                       TextSizeUtility.textSize12.sp),
//                       //         ),
//                       //         SizedBox(
//                       //           height: 7.h,
//                       //         ),
//                       //         Text(
//                       //           data.withdrawType,
//                       //           style: StyleUtility.soraRegular2F3034TextStyle
//                       //               .copyWith(
//                       //                   color: ColorUtility.colorFBF8FF,
//                       //                   fontSize:
//                       //                       TextSizeUtility.textSize14.sp),
//                       //         ),
//                       //       ],
//                       //     ),
//                       //   ],
//                       // ),
//                     ],
//                   ),
//                 );
//               }),
//     ],
//   );
// }
