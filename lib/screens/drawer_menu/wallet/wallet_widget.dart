// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/wallet_deposit_withdraw_history_model.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/wallet_select_widget.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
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
            crossAxisAlignment: CrossAxisAlignment.start,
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
                onTap: () {
                  Routes.withdrawScreen();
                },
                title: "Step Wallet",
                balance: "135668678.09787",
              ),
              SizedBox(
                height: 5.h,
              ),
              SizedBox(
                height: 15.h,
              ),
              SelectWalletWidget(
                onTap: () {
                  Routes.withdrawScreen();
                },
                title: "Referral Wallet",
                balance: "135668678.09787",
              ),
              SizedBox(
                height: 5.h,
              ),
              SizedBox(
                height: 15.h,
              ),
              SelectWalletWidget(
                title: "Vesting Wallet",
                balance: "135668678.09787",
              ),
              SizedBox(
                height: 5.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: GestureDetector(
                  onTap: () {
                    Routes.vestingAmountTransferScreen();
                  },
                  child: Text(
                    "Note :- 100 MNT will be Released on 25th Feb 2026",
                    style: StyleUtility.soraRegular999999TextStyle
                        .copyWith(fontSize: 12.sp),
                  ),
                ),
              ),
            ],
          ));
    },
  );
}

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

