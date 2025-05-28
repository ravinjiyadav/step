import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/nft_box_detail_controller.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/widgets/nft_box_detail_single_category.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/checkbox.dart';
import 'package:step_app/widgets/dialogs/common_dialog.dart';

class NftBoxDetailBuyNowContainer extends StatelessWidget {
  final NftBoxDetailController controller;

  const NftBoxDetailBuyNowContainer({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
            border: Border.all(color: ColorUtility.color434343, width: 0.91),
            borderRadius: BorderRadius.circular(11),
            boxShadow: [
              BoxShadow(color: ColorUtility.color000000.withValues(alpha: 0.10))
            ],
            color: ColorUtility.color000000.withValues(alpha: 0.10)),
        child: Column(
          children: [
            NftBoxDetailSingleCategory(
              title: "Category",
              subTitle: controller
                      .nftDetails.value.boxPurchaseDetails?.categoryName ??
                  "",
              titleStyle: StyleUtility.soraSemiBoldFFFFFTextStyle.copyWith(
                  fontSize: 14.sp,

              ),
              valueStyle: StyleUtility.soraSemiBold56E3FFTextStyle.copyWith(
                  fontSize: 14.sp),

            ),
            NftBoxDetailSingleCategory(
                title: "Valid Till",
                subTitle:
                    controller.nftDetails.value.boxPurchaseDetails?.validity ??
                        ""),
            NftBoxDetailSingleCategory(
                title: "Per Day Reward",
                subTitle: controller
                        .nftDetails.value.boxPurchaseDetails?.rewardPercent ??
                    ""),
            NftBoxDetailSingleCategory(
                title: "Expire On",
                subTitle: controller
                        .nftDetails.value.boxPurchaseDetails?.expiryDate ??
                    ""),
            CustomButton(
              onTap: () {
                final UserController userController = Get.find();
                if (userController.userData.value.bnbAddress == "") {
                  CommonDialogs.connectWalletDialog(onConnect: () {
                   // controller.connectWalletBtnClick();
                    controller.connectWallet();
                  });
                  return;
                } else {
                  controller.buyBtnClick();
                }
              },
              buttonText: "Subscribe Now",
              height: 38.h,
            ),
            // SizedBox(
            //   height: 12.h,
            // ),
            // CustomButton(
            //   onTap: () {
            //     Navigator.pop(context);
            //   },
            //   buttonText: "Upgrade Plan",
            //   height: 38.h,
            // ),
            SizedBox(
              height: 12.h,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                checkboxCustom(controller.termCondCheckBox),
                SizedBox(
                  width: 2.w,
                ),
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
                          style:
                              StyleUtility.soraRegularWhiteTextStyle.copyWith(
                            fontSize: TextSizeUtility.textSize13.sp,
                            decoration: TextDecoration.underline,
                            color: ColorUtility.color5C65E1,
                            decorationColor: ColorUtility.color5C65E1,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Routes.termConditionNftBoxScreen();
                            },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ));
  }
}
