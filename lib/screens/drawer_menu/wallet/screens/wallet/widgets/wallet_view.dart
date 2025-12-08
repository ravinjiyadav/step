import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/uitil_function.dart' show apiPeramDouble;
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/widgets/select_withdraw_wallet_view.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/dialogs/common_dialog.dart';

import 'migrate_wallets_view.dart';

class WalletView extends StatelessWidget {
  WalletView({super.key, required this.controller});

  final WalletController controller;

  final UserController userController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10.h),
        Text(
          "Wallet",
          style: StyleUtility.ts24white600SoroFBF8FF.copyWith(
            fontSize: TextSizeUtility.textSize18.sp,
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          width: getWidth(),
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            image: DecorationImage(
              image: ExactAssetImage(ImageUtility.walletBg),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(8.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Padding(
                  padding: EdgeInsets.all(8.w),
                  child: Text(
                    "Total Balance",
                    style: StyleUtility.ts16white400SoroFBF8FF,
                  ),
                ),
                Row(
                  children: [
                    SizedBox(
                      width: 27.w,
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Image.asset(ImageUtility.anantCoinIcon),
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        text:
                            ' ${controller.walletStatisticsMap.value.totalBalanceAnanta}',
                        style: StyleUtility.ts24white600SoroFBF8FF.copyWith(
                            fontSize: TextSizeUtility.textSize20.sp
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: ' ${AppStrings.coinName}',
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: TextSizeUtility.textSize14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),



                apiPeramDouble(controller.walletStatisticsMap.value
                    .stepWalletBalance) > 0 ||
                    apiPeramDouble(controller.walletStatisticsMap.value
                        .referralWalletBalance) > 0 ?
                Padding(
                  padding:  EdgeInsets.only(top: 7.h),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 27.w,
                        child: Image.asset(ImageUtility.coinIcon),
                      ),
                      RichText(
                        text: TextSpan(
                          text:
                          ' ${controller.walletStatisticsMap.value.totalBalanceMnt}',

                          style: StyleUtility.ts24white600SoroFBF8FF.copyWith(
                            fontSize: TextSizeUtility.textSize20.sp
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: ' MNT',
                              style: TextStyle(
                                fontWeight: FontWeight.w300,
                                fontSize: TextSizeUtility.textSize14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ):SizedBox(),


                userController.userData.value.bnbAddress != ""
                    ? Padding(
                        padding: EdgeInsets.all(8.w),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                getFormattedText(
                                  userController.userData.value.bnbAddress,
                                ),
                                style: StyleUtility.ts14white400Soro.copyWith(),
                              ),
                            ),
                            sizedboxWidth(50),
                            GestureDetector(
                              onTap: () {
                                Clipboard.setData(
                                  ClipboardData(
                                    text: userController
                                        .userData
                                        .value
                                        .bnbAddress,
                                  ),
                                );
                                AppNotifier.showSuccessSnackBar(
                                  message:
                                      '${userController.userData.value.bnbAddress} ${AppStrings.toastCopied}',
                                );
                              },
                              child: Container(
                                width: 38.w,
                                height: 32.h,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.0),
                                  color: ColorUtility.colorE8E8E8,
                                ),
                                child: SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: Image.asset(
                                    ImageUtility.copy,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : SizedBox(height: 20.h),
                sizedboxheight(15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    walletsButton(
                      "Wallets",
                      ImageUtility.walletIconWithBg,
                      controller,
                      () {
                        final UserController userController = Get.find();
                        if (userController.userData.value.bnbAddress == "") {
                          CommonDialogs.connectWalletDialog(
                            onConnect: () {
                              controller.connectWallet();
                            },
                          );
                          return;
                        } else {
                          walletsBottomSheet(controller);
                        }
                      },
                    ),

                    SizedBox(width: 20.w),


                    apiPeramDouble(controller.walletStatisticsMap.value
                        .stepWalletBalance) > 0 ||
                        apiPeramDouble(controller.walletStatisticsMap.value
                            .referralWalletBalance) > 0 ?
                    walletsButton(
                      "Migrate",
                      ImageUtility.migrateIcon,
                      controller,
                      () {
                        final UserController userController = Get.find();
                        if (userController.userData.value.bnbAddress == "") {
                          CommonDialogs.connectWalletDialog(
                            onConnect: () {
                              controller.connectWallet();
                            },
                          );
                          return;
                        } else {
                          migrateBottomSheet(controller);
                        }
                      },
                    )
                        :Expanded(child: SizedBox()),


                  ],
                ),
                sizedboxheight(10),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget walletsButton(
    buttonText,
    image,

    WalletController controller,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: Container(
        height: 44.h,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: ColorUtility.blueGradientColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: MaterialButton(
          onPressed: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 22.h, child: Image.asset(image)),
              sizedboxWidth(5),
              Text(
                buttonText,
                maxLines: 1,
                style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                  fontSize: TextSizeUtility.textSize14.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  walletsBottomSheet(WalletController controller) {
    return showModalBottomSheet(
      isDismissible: true,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: Get.context!,
      builder: (BuildContext context) {
        return SelectWithdrawWalletView(controller: controller);
      },
    );
  }

  migrateBottomSheet(WalletController controller) {
    return showModalBottomSheet(
      isDismissible: true,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: Get.context!,
      builder: (BuildContext context) {
        return MigrateWalletView(controller: controller);
      },
    );
  }
}
