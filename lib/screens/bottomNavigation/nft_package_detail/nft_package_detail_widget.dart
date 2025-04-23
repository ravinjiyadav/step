// // ignore_for_file: prefer_const_constructors
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/models/nft_package_detail_model.dart';
// import 'package:step_app/routes/app_routes.dart';
// import 'package:step_app/screens/bottomNavigation/nft_package_detail/nft_package_detail_controller.dart';
// import 'package:step_app/user_controller/user_controller.dart';
// import 'package:step_app/utilities/app_notifier.dart';
// import 'package:step_app/utilities/app_strings.dart';
// import 'package:step_app/utilities/color_utility.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/enum.dart';
// import 'package:step_app/utilities/image_utility.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/utilities/text_size_utility.dart';
// import 'package:step_app/widgets/buttons/custom_button.dart';
// import 'package:step_app/widgets/dialogs/common_dialog.dart';

// Widget nftDetailData(NFTDetailController controller) {
//   return Container(
//     // height: 634.h,
//     width: getWidth(),
//     padding: EdgeInsets.all(8.w),
//     decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.w),
//         gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: getWidth(0.9),
//           height: 190.h,
//           padding: EdgeInsets.all(2.w),
//           decoration: BoxDecoration(
//               image: DecorationImage(
//                   image: ExactAssetImage(ImageUtility.detailBgImage),
//                   fit: BoxFit.fill)),
//           child: cachedNetworkImageCustom(controller.packageData.value.image,
//               fit: true),
//         ),

//         controller.nftPackageModelCome.value.purchased &&
//                 controller.packageData.value.tncchecked == true
//             ? Padding(
//                 padding: EdgeInsets.only(top: 25.h),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     //  checkboxCustom(controller.termCondCheckBox),

//                     SizedBox(
//                       width: 26.w,
//                       height: 20.h,
//                       child: Checkbox(value: true, onChanged: (val) {}),
//                     ),
//                     sizedboxWidth(8.0),
//                     Expanded(
//                       child: RichText(
//                         textAlign: TextAlign.start,
//                         text: TextSpan(
//                           text:
//                               "I acknowledge that I have read and agreed to the ",
//                           style:
//                               StyleUtility.soraRegularWhiteTextStyle.copyWith(
//                             fontSize: TextSizeUtility.textSize14.sp,
//                           ),
//                           children: <TextSpan>[
//                             TextSpan(
//                               text: "Terms & Conditions",
//                               style: StyleUtility.soraRegularWhiteTextStyle
//                                   .copyWith(
//                                 fontSize: TextSizeUtility.textSize14.sp,
//                                 decoration: TextDecoration.underline,
//                                 color: ColorUtility.color5C65E1,
//                                 decorationColor: ColorUtility.color5C65E1,
//                               ),
//                               recognizer: TapGestureRecognizer()
//                                 ..onTap = () {
//                                   if (controller.packageData.value.isAlpha ==
//                                       true) {
//                                     Routes
//                                         .alphaNftDetailTermConditionWebViewScreen();
//                                   } else {
//                                     Routes
//                                         .nftDetailTermConditionWebViewScreen();
//                                   }
//                                 },
//                             ),
//                           ],
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//               )
//             : SizedBox(),

//         // controller.nftPackageModelCome.value.purchased &&
//         //         controller.packageData.value.tncchecked == false
//         //     ? SizedBox()
//         //     : Row(
//         //         crossAxisAlignment: CrossAxisAlignment.start,
//         //         children: [
//         //           checkboxCustom(controller.termCondCheckBox),
//         //           sizedboxWidth(8.0),
//         //           Expanded(
//         //             child: RichText(
//         //               textAlign: TextAlign.start,
//         //               text: TextSpan(
//         //                 text:
//         //                     "I acknowledge that I have read and agreed to the ",
//         //                 style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//         //                   fontSize: TextSizeUtility.textSize14.sp,
//         //                 ),
//         //                 children: <TextSpan>[
//         //                   TextSpan(
//         //                     text: "Terms & Conditions",
//         //                     style:
//         //                         StyleUtility.soraRegularWhiteTextStyle.copyWith(
//         //                       fontSize: TextSizeUtility.textSize14.sp,
//         //                       decoration: TextDecoration.underline,
//         //                       color: ColorUtility.color5C65E1,
//         //                       decorationColor: ColorUtility.color5C65E1,
//         //                     ),
//         //                     recognizer: TapGestureRecognizer()
//         //                       ..onTap = () {
//         //                         Routes.nftDetailTermConditionWebViewScreen();
//         //                       },
//         //                   ),
//         //                 ],
//         //               ),
//         //             ),
//         //           )
//         //         ],
//         //       ),

//         sizedboxheight(25.h),

//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   controller.packageData.value.name,
//                   style: StyleUtility.ts16white600SoroFBFBFF,
//                 ),
//                 sizedboxheight(7.h),
//                 Container(
//                   padding: EdgeInsets.all(8.w),
//                   decoration: BoxDecoration(
//                       color: ColorUtility.color999999.withValues(alpha: 0.10)),
//                   child: Text(
//                     "\$${controller.packageData.value.price}~${controller.packageData.value.priceEquivalntMnt} MNT",
//                     style: StyleUtility.ts12white400Soro
//                         .copyWith(color: ColorUtility.color999999),
//                   ),
//                 )
//               ],
//             ),
//             buyBtn(controller)
//           ],
//         ),
//        SizedBox(
//          height: 8.h,
//        ),
//         Text(
//           controller.packageData.value.priceFetchMessage,
//           style: StyleUtility.ts14white400Soro
//               .copyWith(color: ColorUtility.colorDBDBDB,
//             fontSize: TextSizeUtility.textSize12.sp
//           ),
//         ),

//         sizedboxheight(20),
//         commanDataContainer(
//             "Type of NFT",
//             // controller.packageData.value.editionTypeId == 1
//             //     ? "Basic NFT"
//             //     : "Limited Edition NFT"
//             controller.packageData.value.editionTypeId == 1
//                 ? "Basic NFT"
//                 : controller.packageData.value.editionTypeId == 2
//                     ? "Limited Edition"
//                     : "Alpha Edition"),
//         sizedboxheight(8),
//         commanDataContainer("Subscription Period",
//             controller.packageData.value.userPlanExpiryDate),
//         sizedboxheight(8),
//         commanDataContainer("Max Steps", controller.packageData.value.capacity),
//         sizedboxheight(8.h),
//         commanDataContainer("NFT ID", controller.packageData.value.uniqueNFTId),
//         sizedboxheight(8.h),
//         commanDataContainer("Per Day Reward",
//             "${controller.packageData.value.rewardPercentPhase1}%"),
//         // sizedboxheight(8.h),
//         // commanDataContainer("Per Month Reward",
//         //     "${controller.packageData.value.perMonthReward}%"),
//         // sizedboxheight(8.h),
//         // commanDataContainer(
//         //     "Total Supply", "${controller.packageData.value.quantity} NFTs"),
//         sizedboxheight(8.h),
//         commanDataContainer("Sold", "${controller.packageData.value.sold} NFT"),
//       ],
//     ),
//   );
// }

// Widget buyBtn(NFTDetailController controller) {
//   return CustomButton(
//     // buttonType: controller.nftPackageModelCome.value.isDisable
//     //     ? ButtonType.disableType
//     //     : null,

//     buttonType: !controller.nftPackageModelCome.value.purchased &&
//             controller.nftPackageModelCome.value.isDisable
//         ? ButtonType.disableType
//         : controller.nftPackageModelCome.value.purchased
//             ? ButtonType.greenButton
//             : null,

//     buttonText:
//         controller.nftPackageModelCome.value.purchased ? "Subscribed" : "Buy",
//     width: getWidth(0.31),
//     height: 40.h,
//     fontsize: 14.sp,
//     borderRadius: 4.r,
//     onTap: () async {
//       if (!controller.nftPackageModelCome.value.purchased &&
//           controller.nftPackageModelCome.value.isDisable) {
//         // CommonMethod.showSuccessToast(
//         //     msg:
//         //         "This package is currently Inactive for purchase. Please explore other packages.");
//         AppNotifier.showSuccessSnackBar(
//             message: AppStrings.toastThisPackageIsCurrentlyInactiveForPurchase);

//         return;
//       }
//       if (controller.nftPackageModelCome.value.purchased) {
//         // CommonMethod.showSuccessToast(msg: "Already Purchased");
//         AppNotifier.showSuccessSnackBar(
//             message: AppStrings.toastAlreadyPurchased);
//         return;
//       }

//       if (controller.nftPackageModelCome.value.isDisable == false) {
//         final UserController userController = Get.find();
//         if (userController.userData.value.bnbAddress == "") {
//           CommonDialogs.connectWalletDialog(onConnect: () {
//             controller.connectWalletBtnClick();
//           });
//           return;
//         } else {
//           controller.buyBtnClick();
//         }
//       }
//     },
//   );
// }

// Widget commanDataContainer(firstText, secondText) {
//   return Container(
//     padding: EdgeInsets.all(8.w),
//     decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(4.r),
//         border: Border.all(
//             color: ColorUtility.colorFFFFF.withValues(alpha: 0.50), width: 0.2),
//         gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Expanded(
//             child: Text(
//           firstText,
//           style: StyleUtility.ts14white400Soro
//               .copyWith(color: ColorUtility.colorDBDBDB),
//         )),
//         Text(
//           secondText,
//           style: StyleUtility.ts14white400Soro
//               .copyWith(color: ColorUtility.colorFBF8FF),
//         ),
//       ],
//     ),
//   );
// }

// // Recent purchase
// Widget recentPurchase(List<NftPackageHistoryModel> dataList) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         "Purchase History",
//         style: StyleUtility.ts16white400SoroFBF8FF,
//       ),
//       sizedboxheight(10.h),
//       ListView.builder(
//           itemCount: dataList.length,
//           shrinkWrap: true,
//           physics: NeverScrollableScrollPhysics(),
//           itemBuilder: (context, i) {
//             NftPackageHistoryModel data = dataList[i];
//             // String formattedText = getFormattedText(data.purchaseBy);

//             return Container(
//               // height: 208,
//               padding: EdgeInsets.all(8.w),
//               margin: EdgeInsets.only(bottom: 10.h),
//               decoration: BoxDecoration(
//                   border:
//                       Border.all(color: Colors.white.withValues(alpha: 0.2)),
//                   borderRadius: BorderRadius.circular(8.0),
//                   gradient:
//                       LinearGradient(colors: ColorUtility.borderButtonColor)),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Date",
//                             style: StyleUtility.soraRegular2F3034TextStyle
//                                 .copyWith(
//                                     color: ColorUtility.color999999,
//                                     fontSize: TextSizeUtility.textSize12.sp),
//                           ),
//                           Text(
//                             data.datetime,
//                             style: StyleUtility.soraRegular2F3034TextStyle
//                                 .copyWith(
//                                     color: ColorUtility.colorFBF8FF,
//                                     fontSize: TextSizeUtility.textSize14.sp),
//                           ),
//                         ],
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Text(
//                             "NFT Type",
//                             style: StyleUtility.soraRegular2F3034TextStyle
//                                 .copyWith(
//                                     color: ColorUtility.color999999,
//                                     fontSize: TextSizeUtility.textSize12.sp),
//                           ),
//                           Text(
//                             data.editionTypeId == 1
//                                 ? "Basic NFT"
//                                 : "Limited Edition NFT",
//                             style: StyleUtility.soraRegular2F3034TextStyle
//                                 .copyWith(
//                                     color: ColorUtility.colorFBF8FF,
//                                     fontSize: TextSizeUtility.textSize14.sp),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                   Divider(
//                     color: ColorUtility.color999999.withValues(alpha: 0.20),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "NFT ID",
//                             style: StyleUtility.soraRegular2F3034TextStyle
//                                 .copyWith(
//                                     color: ColorUtility.color999999,
//                                     fontSize: TextSizeUtility.textSize12.sp),
//                           ),
//                           Text(
//                             data.uniqueId.toString(),
//                             style: StyleUtility.soraRegular2F3034TextStyle
//                                 .copyWith(
//                                     color: ColorUtility.colorFBF8FF,
//                                     fontSize: TextSizeUtility.textSize14.sp),
//                           ),
//                         ],
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Text(
//                             "Price MNT",
//                             style: StyleUtility.soraRegular2F3034TextStyle
//                                 .copyWith(
//                                     color: ColorUtility.color999999,
//                                     fontSize: TextSizeUtility.textSize12.sp),
//                           ),
//                           Text(
//                             "${data.priceMNT} MNT",
//                             style: StyleUtility.soraRegular2F3034TextStyle
//                                 .copyWith(
//                                     color: ColorUtility.colorFBF8FF,
//                                     fontSize: TextSizeUtility.textSize14.sp),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                   Divider(
//                     color: ColorUtility.color999999.withValues(alpha: 0.20),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "Price USD",
//                               style: StyleUtility.soraRegular2F3034TextStyle
//                                   .copyWith(
//                                       color: ColorUtility.color999999,
//                                       fontSize: TextSizeUtility.textSize12.sp),
//                             ),
//                             Text(
//                               "\$${data.priceUSD}",
//                               style: StyleUtility.soraRegular2F3034TextStyle
//                                   .copyWith(
//                                       color: ColorUtility.colorFBF8FF,
//                                       fontSize: TextSizeUtility.textSize14.sp),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             Text(
//                               "Purchased By",
//                               style: StyleUtility.soraRegular2F3034TextStyle
//                                   .copyWith(
//                                       color: ColorUtility.color999999,
//                                       fontSize: TextSizeUtility.textSize12.sp),
//                             ),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.end,
//                               children: [
//                                 Text(
//                                   // formattedText,
//                                   getFormattedText(data.purchaseBy),
//                                   style: StyleUtility.soraRegular2F3034TextStyle
//                                       .copyWith(
//                                           color: ColorUtility.colorFBF8FF,
//                                           fontSize:
//                                               TextSizeUtility.textSize14.sp),
//                                 ),
//                                 GestureDetector(
//                                     onTap: () async {
//                                       await Clipboard.setData(
//                                           ClipboardData(text: data.purchaseBy));
//                                       // showToast("Copied ${data.purchaseBy}",
//                                       //     color: Colors.green);
//                                       AppNotifier.showSuccessSnackBar(
//                                           message:
//                                               "${AppStrings.toastCopied} ${data.purchaseBy}");
//                                       // copied successfully
//                                     },
//                                     child: Icon(
//                                       Icons.copy,
//                                       size: 20,
//                                       color: ColorUtility.colorFFFFF,
//                                     ))
//                               ],
//                             ),
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                   Divider(
//                     color: ColorUtility.color999999.withValues(alpha: 0.20),
//                   )
//                 ],
//               ),
//             );
//           }),
//     ],
//   );
// }
