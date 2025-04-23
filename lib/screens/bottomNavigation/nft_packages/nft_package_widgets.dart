// // ignore_for_file: prefer_const_constructors

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
// import 'package:step_app/models/nftpackage_model.dart';
// import 'package:step_app/routes/app_routes.dart';
// import 'package:step_app/screens/bottomNavigation/nft_packages/nft_package_controller.dart';
// import 'package:step_app/utilities/app_strings.dart';
// import 'package:step_app/utilities/color_utility.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/enum.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/widgets/buttons/custom_button.dart';
// import 'package:step_app/widgets/no_data_found.dart';

// mixin NFTWidgets {
//   // ----- Tab
//   Widget tabbarCustomNFT(NftPackagesController controller) {
//     return Container(
//       width: getWidth(),
//       margin: EdgeInsets.symmetric(horizontal: 16.w),
//       height: 32.h,
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           tabWidgetNFT(controller, 0, 'Limited Edition'),
//           tabWidgetNFT(controller, 1, 'Alpha Edition')
//         ],
//       ),
//     );
//   }

//   Widget tabWidgetNFT(
//       NftPackagesController controller, int tabIndex, String title) {
//     bool isCurrentTab = controller.tabCurrentIndex.value == tabIndex;
//     return InkWell(
//       onTap: () {
//         controller.tabCurrentIndex.value = tabIndex;
//       },
//       child: Container(
//         width: getWidth(0.44),
//         decoration: BoxDecoration(
//             gradient: isCurrentTab ? gradient :disableGradient ,
//             color:
//                 isCurrentTab ? ColorUtility.whiteColor : ColorUtility.bgColor,
//             borderRadius: borderRadiuscircular(4.r)),
//         child: Center(
//           child: Text(
//             title,
//             style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w600,
//                 color: isCurrentTab
//                     ? ColorUtility.whiteColor
//                     : ColorUtility.colorDBDBDB .withValues(alpha:0.9)),
//           ),
//         ),
//       ),
//     );
//   }

// // --- tabview
//   Widget tabViewWidgetNFT(List<NftPackageModel> packageList, int id) {
//     return Obx(
//       () => Expanded(
//         child: packageList.isEmpty
//             ? noDataFound()
//             : SingleChildScrollView(
//                 child: Wrap(
//                   alignment: WrapAlignment.spaceBetween,
//                   runSpacing: 15.h,
//                   spacing: 10.w,
//                   crossAxisAlignment: WrapCrossAlignment.start,
//                   children: packageList
//                       .map((NftPackageModel nftPackageModel) => Container(
//                             width: getWidth(0.44),
//                             padding: EdgeInsets.all(8.w),
//                             decoration: BoxDecoration(
//                                 color: ColorUtility.bgColor,
//                                 gradient: LinearGradient(
//                                     colors: ColorUtility.borderButtonColor),
//                                 borderRadius: borderRadiuscircular(8.r)),
//                             child: InkWell(
//                               onTap: () {
//                                 Routes.nftDetailScreen(nftPackageModel, id);
//                               },
//                               child: Column(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Container(
//                                       width: getWidth(0.46),
//                                       height: 106.h,
//                                       decoration: BoxDecoration(
//                                           border: borderCustom(),
//                                           gradient: LinearGradient(
//                                               colors: ColorUtility
//                                                   .borderColor30opacity),
//                                           borderRadius:
//                                               borderRadiuscircular(6.r)),
//                                       child: cachedNetworkImageCustom(
//                                           nftPackageModel.image,
//                                           fit: true)),
//                                   sizedboxheight(20.0),
//                                   Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         nftPackageModel.name,
//                                         style: StyleUtility
//                                             .ts15white600SoroFBF8FF
//                                             .copyWith(fontSize: 12.sp),
//                                       ),
//                                       sizedboxheight(10.h),
//                                       titleValueRowWidget("Price",
//                                           '\$${nftPackageModel.price}'),
//                                       sizedboxheight(10.h),
//                                       // titleValueRowWidget("Remaining NFT",
//                                       //     nftPackageModel.remaining.toString()),
//                                       // sizedboxheight(8.h),
//                                       titleValueRowWidget(
//                                           nftPackageModel.purchased
//                                               ? "Expire"
//                                               : "Validity",
//                                           nftPackageModel.expireDate),
//                                       sizedboxGetheight(0.03),
//                                       CustomButton(
//                                         buttonType:
//                                             !nftPackageModel.purchased &&
//                                                     nftPackageModel.isDisable
//                                                 ? ButtonType.disableType
//                                                 : nftPackageModel.purchased
//                                                     ? ButtonType.greenButton
//                                                     : null,
//                                         buttonText: nftPackageModel.purchased
//                                             // ? "Subscribed"
//                                             // : "Buy",
//                                             ? AppStrings.buttonSubscribed
//                                             : AppStrings.buttonBuy,
//                                         width: getWidth(0.38),
//                                         height: 32.h,
//                                         fontsize: 14.sp,
//                                         borderRadius: 4.r,
//                                         onTap: () {
//                                           Routes.nftDetailScreen(
//                                               nftPackageModel, id);
//                                         },
//                                       )
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ))
//                       .toList(),
//                 ),
//               ),
//       ),
//     );
//   }
// }
