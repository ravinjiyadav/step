import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/subsciption/expansion_container_list.dart';
import 'package:step_app/screens/drawer_menu/subsciption/subscription_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class NftBoxSubscriptionPage extends StatelessWidget {
  final SubscriptionController controller;

  const NftBoxSubscriptionPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        border: Border.all(color: ColorUtility.color434343, width: 0.91),
        borderRadius: BorderRadius.circular(11),
        boxShadow: [
          BoxShadow(color: ColorUtility.color000000.withValues(alpha: 0.10)),
        ],
        color: ColorUtility.color000000.withValues(alpha: 0.10),
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          SizedBox(
            height: 190.h,
            width: getWidth(),
            child: Image.asset(
              ImageUtility.commonFooterBgImg,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(14.w),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
            onTap :(){

            //  AppLogger.logD("${Navigator.maybePop(context)}");
            },
                      child: Text(
                        "NFT Box",
                        style: StyleUtility.soraSemiBoldFBF8FFTextStyle.copyWith(
                          fontSize: 22.sp,
                        ),
                      ),
                    ),
                    Text(
                      controller.nftDetails.value.amountUsd ?? "0",
                      style: StyleUtility.soraSemiBoldFBF8FFTextStyle.copyWith(
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                     // "Total Subscription",
                      "Total Alliance",
                      style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: ColorUtility.colorD3D3AF,
                      ),
                    ),
                    Text(
                      controller.nftDetails.value.amountMnt ?? "0 MNT",
                      style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: ColorUtility.colorD3D3AF,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        width: 45.w,
                        child: Image.asset(ImageUtility.sprinkleLeft),
                      ),
                      SizedBox(
                        width: 153.w,
                        child: Image.asset(
                          ImageUtility.nftBoxImg,
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(
                        width: 45.w,
                        child: Image.asset(ImageUtility.sprinkleLeft),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25.h),
                (controller.nftDetails.value.amountUsd ?? 0) != 0
                    ? Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.w),
                          border: Border.all(
                            color: ColorUtility.colorFFFFF,
                            width: 0.4,
                          ),
                        ),
                        child: Theme(
                          data: Theme.of(
                            context,
                          ).copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            collapsedIconColor: ColorUtility.colorFFFFF,
                            iconColor: ColorUtility.colorFFFFF,
                            tilePadding: EdgeInsets.symmetric(horizontal: 15.w),
                            title: Text(
                              "View Details",
                              style: StyleUtility.soraRegularFFFFFTextStyle
                                  .copyWith(
                                    fontSize: TextSizeUtility.textSize14.sp,
                                  ),
                            ),
                            children: [
                              Padding(
                                padding: EdgeInsets.all(8.w),
                                child: Column(
                                  children: [
                                    ExpansionContainerList(
                                      title: "Category",
                                      subTitle:
                                          controller
                                              .nftDetails
                                              .value
                                              .categoryName ??
                                          "",
                                      colorChnge: true,
                                    ),
                                    ExpansionContainerList(
                                      title: "Valid Till",
                                      subTitle:
                                          controller
                                              .nftDetails
                                              .value
                                              .validity ??
                                          "",
                                    ),
                                    ExpansionContainerList(
                                      title: "Max Steps",
                                      subTitle:
                                          "${controller.nftDetails.value.maxSteps ?? ""}",
                                    ),
                                    ExpansionContainerList(
                                      title: "Per Day Reward",
                                      subTitle:
                                          controller
                                              .nftDetails
                                              .value
                                              .rewardPercent ??
                                          "",
                                    ),
                                    CustomButton(
                                      height: 42.h,
                                      borderRadius: 4.0,
                                      onTap: () {
                                        Routes.nftboxHistoryScreen();
                                      },
                                      buttonText: "View History",
                                    ),
                                    SizedBox(height: 8.h),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : SizedBox(),
              //   deviceTypeIsIos()
              //       ? Padding(
              //           padding: EdgeInsets.only(
              //             left: 5.w,
              //             right: 5.w,
              //             top: 10.h,
              //           ),
              //           child: RichText(
              //             textAlign: TextAlign.center,
              //             text: TextSpan(
              //               text:
              //                   'To purchase any subscription package, simply visit',
              //               style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
              //                 fontSize: 16.sp,
              //               ),
              //               children: <TextSpan>[
              //                 TextSpan(
              //                   text: ' Stepmint.io ',
              //                   style: StyleUtility.ts16white400SoroFBF8FF
              //                       .copyWith(
              //                         color: ColorUtility.color5C65E1,
              //                         fontSize: 16.sp,
              //                       ),
              //                   recognizer: TapGestureRecognizer()
              //                     ..onTap = () async {
              //                       AppLogger.logD("Tapped");
              //                       await Clipboard.setData(
              //                         ClipboardData(text: "StepMint.io"),
              //                       );
              //                       // AppNotifier.showSuccessSnackBar(
              //                       //     message: "Copied StepMint.io");
              //                       AppNotifier.showSuccessSnackBar(
              //                         message: AppStrings.toastCopiedStepMintIo,
              //                       );
              //                     },
              //                 ),
              //               ],
              //             ),
              //           ),
              //         )
              //       : const SizedBox(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
