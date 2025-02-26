// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/wallet_deposit_withdraw_history_model.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/drawer_menu/wallet/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/wallet_select_widget.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/dialogs/common_dialog.dart';
import 'package:step_app/widgets/no_data_found.dart';

Widget stepmintBalanceWalletContainer(WalletController controller) {
  final UserController userController = Get.find();
  return Container(
    width: getWidth(),
    padding: EdgeInsets.all(8.w),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        image: DecorationImage(
            image: ExactAssetImage(ImageUtility.walletBg), fit: BoxFit.cover)),
    child: Padding(
      padding: EdgeInsets.all(8.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              // "Main Wallet",
              "Wallet Balance",
              // "Step Wallet",
              style: StyleUtility.ts16white400SoroFBF8FF,
            ),
          ),
          Row(
            children: [
              SizedBox(
                width: getWidth(0.07),
                child: Image.asset(ImageUtility.coinIcon),
              ),
              RichText(
                  text: TextSpan(
                // text: ' ${controller.walletStatisticsMap.value.mainBalance}',
                text: ' ${controller.walletStatisticsMap.value.stepBalance}',
                style: StyleUtility.ts24white600SoroFBF8FF,
                children: <TextSpan>[
                  TextSpan(
                      text: ' MNT',
                      style: TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: TextSizeUtility.textSize16)),
                ],
              )),
            ],
          ),
          userController.userData.value.bnbAddress != ""
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          // userController.userData.value.bnbAddress,
                          getFormattedText(
                              userController.userData.value.bnbAddress),

                          style: StyleUtility.ts14white400Soro.copyWith(),
                        ),
                      ),
                      sizedboxWidth(50),
                      GestureDetector(
                          onTap: () {
                            Clipboard.setData(ClipboardData(
                              text: userController.userData.value.bnbAddress,
                            ));
                            // CommonMethod.showSuccessToast(
                            //     msg:
                            //         '${userController.userData.value.bnbAddress} Copied');
                            AppNotifier.showSuccessSnackBar(
                                message:
                                    '${userController.userData.value.bnbAddress} ${AppStrings.toastCopied}');
                          },
                          child: Container(
                            width: 38.w,
                            height: 32.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                color: ColorUtility.colorE8E8E8),
                            child: SizedBox(
                              width: 16,
                              height: 16,
                              child: Image.asset(
                                ImageUtility.copy,
                                color: Colors.black,
                              ),
                            ),
                          ))
                    ],
                  ),
                )
              : SizedBox(
                  height: 20.h,
                ),
          sizedboxheight(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              transferBtnWidget(
                  "Withdraw", ImageUtility.withdraw, 2, controller),
            ],
          ),
          sizedboxheight(10),
        ],
      ),
    ),
  );
}

Widget mainBalanceWalletContainer(WalletController controller) {
  return Obx(
      () => apiPeramNumber(controller.walletStatisticsMap.value.mainBalance) > 0
          ? Container(
              margin: EdgeInsets.only(top: 24.h),
              padding: EdgeInsets.all(8.w),
              width: getWidth(),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  gradient: LinearGradient(
                      colors: ColorUtility.borderButtonColor20opacity)),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sizedboxheight(10),
                        Text(
                          "Main Wallet",
                          style: StyleUtility.ts16white400SoroFBF8FF,
                        ),
                        sizedboxheight(10),
                        Row(
                          children: [
                            SizedBox(
                              width: getWidth(0.07),
                              child: Image.asset(ImageUtility.coinIcon),
                            ),
                            RichText(
                                text: TextSpan(
                              text:
                                  ' ${controller.walletStatisticsMap.value.mainBalance}',
                              style: StyleUtility.ts24white600SoroFBF8FF,
                              children: <TextSpan>[
                                TextSpan(
                                    text: ' MNT',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w300,
                                        fontSize: TextSizeUtility.textSize16)),
                              ],
                            )),
                          ],
                        ),
                        sizedboxheight(15),
                      ],
                    ),
                    // transferBtnWidget(
                    //     "Transfer", ImageUtility.transferIcon, 1, controller),
                  ],
                ),
              ),
            )
          : Container());
}

// Widget comanContainerTransferWithdrawDeposit(
//     buttonText, image, int type, WalletController controller) {
//   return Container(
//     height: 50.h,
//     // width: 115.w,
//     decoration: BoxDecoration(
//       gradient: LinearGradient(
//           colors: type == 3
//               ? ColorUtility.btnDisableGradient
//               : ColorUtility.blueGradientColor),
//       borderRadius: BorderRadius.circular(8),
//     ),
//     child: ElevatedButton(
//         onPressed: () {
//           switch (type) {
//             case 1:
//               showdialogDConfirmationTransactiondialog(
//                   controller, "Message", "Do you want to confirm the Transfer");
//
//               break;
//             case 2:
//               Routes.withdrawScreen();
//               break;
//             case 3:
//               // Routes.depositScreen();
//               break;
//             default:
//           }
//         },
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           shadowColor: const Color.fromARGB(0, 89, 51, 51),
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         ),
//         child: Row(
//           children: [
//             SizedBox(
//               height: 24.h,
//               child: Image.asset(image),
//             ),
//             sizedboxWidth(3),
//             Text(
//               buttonText,
//               maxLines: 1,
//               style: StyleUtility.soraRegularWhiteTextStyle
//                   .copyWith(fontSize: TextSizeUtility.textSize14.sp),
//             ),
//           ],
//         )),
//   );
// }

Widget transferBtnWidget(
    buttonText, image, int type, WalletController controller) {
  return Container(
      height: 44.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: ColorUtility.blueGradientColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: MaterialButton(
        onPressed: () {
          final UserController userController = Get.find();
          if (userController.userData.value.bnbAddress == "") {
            CommonDialogs.connectWalletDialog(onConnect: () {
              controller.connectWalletBtnClick();
            });
            return;
          } else {
            withdrawBottomSheet();
            // Routes.withdrawScreen();
          }
          // switch (type) {
          //   case 1:
          //     showdialogDConfirmationTransactiondialog(controller, "Message",
          //         "Do you want to confirm the transfer?");
          //
          //     break;
          //   case 2:
          //     Routes.withdrawScreen();
          //     break;
          //   case 3:
          //     // Routes.depositScreen();
          //     break;
          //   default:
          // }
        },
        child: Row(
          children: [
            SizedBox(
              height: 22.h,
              child: Image.asset(image),
            ),
            sizedboxWidth(5),
            Text(
              buttonText,
              maxLines: 1,
              style: StyleUtility.soraRegularWhiteTextStyle
                  .copyWith(fontSize: TextSizeUtility.textSize14.sp),
            ),
          ],
        ),
      ));
}

withdrawBottomSheet() {
  return showModalBottomSheet(
    isDismissible: true,
    context: Get.context!,
    builder: (BuildContext context) {
      return Container(
          decoration: BoxDecoration(
              color: ColorUtility.color0D0D0E,
              borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(12.0),
                  topRight: const Radius.circular(12.0))),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12.0),
                        topRight: const Radius.circular(12.0)),
                    gradient:
                        LinearGradient(colors: ColorUtility.blueGradientColor)),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 5.w,
                      ),
                      Text(
                        'Select Withdraw wallet',
                        style: StyleUtility.soraBoldFBF8FFTextStyle
                            .copyWith(fontSize: 16.sp),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              SelectWalletWidget(
                title: "Main Wallet",
                balance: "135668678.09787",
                withdrawButtonShow: true,
              ),
              SizedBox(
                height: 5.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Next Withdrawal Available In :",
                      style: StyleUtility.soraRegular999999TextStyle
                          .copyWith(fontSize: 10.sp),
                    ),
                    Text(
                      "168:48:52",
                      style: StyleUtility.soraRegular999999TextStyle
                          .copyWith(fontSize: 10.sp),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              SelectWalletWidget(
                title: "Referral Wallet",
                balance: "135668678.09787",
                withdrawButtonShow: true,
              ),
              SizedBox(
                height: 5.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Next Withdrawal Available In :",
                      style: StyleUtility.soraRegular999999TextStyle
                          .copyWith(fontSize: 10.sp),
                    ),
                    Text(
                      "168:48:52",
                      style: StyleUtility.soraRegular999999TextStyle
                          .copyWith(fontSize: 10.sp),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              SelectWalletWidget(
                title: "Vesting Wallet",
                balance: "135668678.09787",
                withdrawButtonShow: false,
              ),
              SizedBox(
                height: 5.h,
              ),
              Text(
                "Note :- This amount will transfer to your main wallet after 365 day.",
                style: StyleUtility.soraRegular999999TextStyle
                    .copyWith(fontSize: 10.sp),
              ),
            ],
          ));
    },
  );
}

// ElevatedButton(
//     onPressed: () {
//       switch (type) {
//         case 1:
//           showdialogDConfirmationTransactiondialog(controller, "Message",
//               "Do you want to confirm the transfer?");

//           break;
//       }
//     },
//     style: ElevatedButton.styleFrom(
//       padding: EdgeInsets.symmetric(horizontal: 15.w),
//       backgroundColor: Colors.transparent,
//       shadowColor: const Color.fromARGB(0, 89, 51, 51),
//       shape:
//           RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//     ),
//     child: Row(
//       children: [
//         SizedBox(
//           height: 22.h,
//           child: Image.asset(image),
//         ),
//         sizedboxWidth(3),
//         Text(
//           buttonText,
//           maxLines: 1,
//           style: StyleUtility.soraRegularWhiteTextStyle
//               .copyWith(fontSize: TextSizeUtility.textSize14.sp),
//         ),
//       ],
//     )),

Widget statics(text, buttonText, index) {
  return Container(
    height: 109.h,
    padding: EdgeInsets.all(20.w),
    decoration: BoxDecoration(
      image: DecorationImage(
          image: ExactAssetImage(ImageUtility.staticsBgImg), fit: BoxFit.cover),
      borderRadius: BorderRadius.circular(8.0),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(text,
            style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                fontSize: 12.sp,
                color: ColorUtility.colorFBF8FF,
                fontWeight: FontWeight.w700)),
        Text(
          index == 3 ? '$buttonText' : buttonText,
          textAlign: TextAlign.center,
          style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
              fontSize: TextSizeUtility.textSize14.sp,
              color: ColorUtility.color999999),
        ),
      ],
    ),
  );
}

Widget recentPurchase(WalletController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: getWidth(),
        padding: EdgeInsets.all(8.sp),
        decoration: BoxDecoration(
            border: Border(
          bottom: BorderSide(
            color: ColorUtility.color999999.withValues(alpha: 0.25),
            width: 1.0,
          ),
          top: BorderSide(
            color: ColorUtility.color999999.withValues(alpha: 0.25),
            width: 1.0,
          ),
        )),
        child: Text(
          "Wallet History",
          textAlign: TextAlign.center,
          style: StyleUtility.ts16white400SoroFBF8FF,
        ),
      ),
      Padding(
        padding: EdgeInsets.only(left: 8.w, top: 10.h),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  controller.selectedTabIndex.value = 1;
                  controller.update();
                },
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  width: 70.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      gradient: controller.selectedTabIndex == 1
                          ? const LinearGradient(
                              colors: ColorUtility.blueGradientColor)
                          : LinearGradient(
                              colors: ColorUtility.borderButtonColor),
                      borderRadius: BorderRadius.circular(4.w)),
                  child: Text(
                    'Main Wallet',
                    style: StyleUtility.ts12white400SoroFBF8FF.copyWith(
                        fontWeight: controller.selectedTabIndex.value == 1
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: controller.selectedTabIndex.value == 1
                            ? ColorUtility.colorFFFFF
                            : ColorUtility.colorDBDBDB),
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  controller.selectedTabIndex.value = 2;
                  controller.update();
                },
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      gradient: controller.selectedTabIndex.value == 2
                          ? const LinearGradient(
                              colors: ColorUtility.blueGradientColor)
                          : LinearGradient(
                              colors: ColorUtility.borderButtonColor),
                      borderRadius: BorderRadius.circular(4.w)),
                  child: Text(
                    'Referral Wallet',
                    style: StyleUtility.ts12white400SoroFBF8FF.copyWith(
                        fontWeight: controller.selectedTabIndex.value == 2
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: controller.selectedTabIndex.value == 2
                            ? ColorUtility.colorFFFFF
                            : ColorUtility.colorDBDBDB),
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  controller.selectedTabIndex.value = 3;
                  controller.update();
                },
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      gradient: controller.selectedTabIndex.value == 3
                          ? const LinearGradient(
                              colors: ColorUtility.blueGradientColor)
                          : LinearGradient(
                              colors: ColorUtility.borderButtonColor),
                      borderRadius: BorderRadius.circular(4.w)),
                  child: Text(
                    'Vesting Wallet',
                    style: StyleUtility.ts12white400SoroFBF8FF.copyWith(
                        fontWeight: controller.selectedTabIndex.value == 3
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: controller.selectedTabIndex.value == 3
                            ? ColorUtility.colorFFFFF
                            : ColorUtility.colorDBDBDB),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      controller.selectedTabIndex.value == 1
          ? mainWalletHistory(controller)
          : controller.selectedTabIndex.value == 2
              ? refrerralWalletHistory(controller)
              : controller.selectedTabIndex.value == 3
                  ? vestingWalletHistory(controller)
                  : Container()
    ],
  );
}

Widget mainWalletHistory(WalletController controller) {
  return controller.isLoading.value
      ? circleProgressIndCustom(topPadding: 20.h)
      : controller.walletHistoryDepoWithList.isEmpty
          ? noDataFound(topPadding: 20.h)
          : ListView.builder(
              itemCount: controller.walletHistoryDepoWithList.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, i) {
                WalletHistoryDepoWithModel data =
                    controller.walletHistoryDepoWithList[i];
                return Container(
                  margin: EdgeInsets.only(top: 20.0),
                  decoration: BoxDecoration(
                    color: ColorUtility.color151515,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 24.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(8.w),
                              topLeft: Radius.circular(8.w),
                            ),
                            gradient: LinearGradient(
                                colors: ColorUtility.borderColor30opacity)),
                        child: Row(
                          children: [
                            Text(
                              "Type",
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                      color: ColorUtility.color999999,
                                      fontSize: TextSizeUtility.textSize10.sp),
                            ),
                            SizedBox(
                              width: 7.w,
                            ),
                            Text(
                              data.txnType,
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                      color: ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize10.sp),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Requested Date",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  data.requestDate,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                            // data.status.toLowerCase() == 'rejected'
                            //     ||
                            //             data.status.toLowerCase() == 'pending'
                            //     ? Container()
                            //     :
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Approved Date",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  data.status.toLowerCase() == 'rejected' ||
                                          data.status.toLowerCase() == 'pending'
                                      ? "NA"
                                      : data.approvedDate,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                )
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
                                          color: data.status == "Approved"
                                              ? ColorUtility.color20CA3B
                                              : data.status == "Pending"
                                                  ? ColorUtility.colorFFEE58
                                                  : ColorUtility.colorFC2E2E,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.only(right: 8.w, bottom: 8.w, left: 8.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Requested Time",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  data.requestTime,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Approved Time",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  data.approvedTime,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Amount",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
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
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              });
}

Widget refrerralWalletHistory(WalletController controller) {
  return controller.isLoading.value
      ? circleProgressIndCustom(topPadding: 20.h)
      : controller.walletHistoryDepoWithList.isEmpty
          ? noDataFound(topPadding: 20.h)
          : ListView.builder(
              itemCount: controller.walletHistoryDepoWithList.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, i) {
                WalletHistoryDepoWithModel data =
                    controller.walletHistoryDepoWithList[i];
                return Container(
                  margin: EdgeInsets.only(top: 20.0),
                  decoration: BoxDecoration(
                    color: ColorUtility.color151515,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 24.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(8.w),
                              topLeft: Radius.circular(8.w),
                            ),
                            gradient: LinearGradient(
                                colors: ColorUtility.borderColor30opacity)),
                        child: Row(
                          children: [
                            Text(
                              "Type",
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                      color: ColorUtility.color999999,
                                      fontSize: TextSizeUtility.textSize10.sp),
                            ),
                            SizedBox(
                              width: 7.w,
                            ),
                            Text(
                              data.txnType,
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                      color: ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize10.sp),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Requested Date",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  data.requestDate,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                            // data.status.toLowerCase() == 'rejected'
                            //     ||
                            //             data.status.toLowerCase() == 'pending'
                            //     ? Container()
                            //     :
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Approved Date",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  data.status.toLowerCase() == 'rejected' ||
                                          data.status.toLowerCase() == 'pending'
                                      ? "NA"
                                      : data.approvedDate,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                )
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
                                          color: data.status == "Approved"
                                              ? ColorUtility.color20CA3B
                                              : data.status == "Pending"
                                                  ? ColorUtility.colorFFEE58
                                                  : ColorUtility.colorFC2E2E,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.only(right: 8.w, bottom: 8.w, left: 8.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Requested Time",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  data.requestTime,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Approved Time",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  data.approvedTime,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Amount",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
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
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              });
}

Widget vestingWalletHistory(WalletController controller) {
  return controller.isLoading.value
      ? circleProgressIndCustom(topPadding: 20.h)
      : controller.walletHistoryDepoWithList.isEmpty
          ? noDataFound(topPadding: 20.h)
          : ListView.builder(
              itemCount: controller.walletHistoryDepoWithList.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, i) {
                WalletHistoryDepoWithModel data =
                    controller.walletHistoryDepoWithList[i];
                return Container(
                  margin: EdgeInsets.only(top: 20.0),
                  decoration: BoxDecoration(
                    color: ColorUtility.color151515,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 24.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(8.w),
                              topLeft: Radius.circular(8.w),
                            ),
                            gradient: LinearGradient(
                                colors: ColorUtility.borderColor30opacity)),
                        child: Row(
                          children: [
                            Text(
                              "Type",
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                      color: ColorUtility.color999999,
                                      fontSize: TextSizeUtility.textSize10.sp),
                            ),
                            SizedBox(
                              width: 7.w,
                            ),
                            Text(
                              data.txnType,
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                      color: ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize10.sp),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Requested Date",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  data.requestDate,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                            // data.status.toLowerCase() == 'rejected'
                            //     ||
                            //             data.status.toLowerCase() == 'pending'
                            //     ? Container()
                            //     :
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Approved Date",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 7.h,
                                ),
                                Text(
                                  data.status.toLowerCase() == 'rejected' ||
                                          data.status.toLowerCase() == 'pending'
                                      ? "NA"
                                      : data.approvedDate,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                )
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
                                          color: data.status == "Approved"
                                              ? ColorUtility.color20CA3B
                                              : data.status == "Pending"
                                                  ? ColorUtility.colorFFEE58
                                                  : ColorUtility.colorFC2E2E,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.only(right: 8.w, bottom: 8.w, left: 8.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Requested Time",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  data.requestTime,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Approved Time",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  data.approvedTime,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Amount",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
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
                                              TextSizeUtility.textSize12.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              });
}

Future<bool> showdialogDConfirmationTransactiondialog(
    WalletController controller, String title, String text) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        title: Text(
          title,
          style: StyleUtility.ts16white700SoroFBF8FF,
        ),
        content: SizedBox(
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Text(text,
                    textAlign: TextAlign.center,
                    style: StyleUtility.ts14white400Soro),
              ),
            ],
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: <Widget>[
          Button(
            onPressed: () {
              controller.amountTransfer();
              Navigator.of(context).pop(true);
            },
            buttonName: AppStrings.buttonConfirm,
            btnWidth: getWidth(0.23),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
          sizedboxWidth(10),
          Button(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            buttonName: AppStrings.buttonNo,
            btnWidth: getWidth(0.23),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
        ],
      );
    },
  );

  return showPopUp ?? false;
}
