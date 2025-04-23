// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/models/nftpackage_model.dart';
// import 'package:step_app/routes/app_routes.dart';
// import 'package:step_app/screens/drawer_menu/alpha_package/alpha_package_controller.dart';
// import 'package:step_app/utilities/app_strings.dart';
// import 'package:step_app/utilities/color_utility.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/enum.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/widgets/appbars/common_appbar.dart';
// import 'package:step_app/widgets/buttons/custom_button.dart';
// import 'package:step_app/widgets/no_data_found.dart';

// class AlphaPackageScreen extends StatelessWidget {
//   AlphaPackageScreen({super.key});

//   final AlphaPackageController controller = Get.find();

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() => controller.isLoading.value
//         ? circleProgressIndCustom()
//         : controller.alphaPackageList.isEmpty
//             ? noDataFound(topPadding: 20.h)
//             : Scaffold(
//                 appBar: appbarOnlyTitleCenter("Alpha Packages",
//                     centerTitle: false, isBackBtnShow: true),
//                 body: SingleChildScrollView(
//                   child: Center(
//                     child: Wrap(
//                       alignment: WrapAlignment.spaceBetween,
//                       runSpacing: 15.h,
//                       spacing: 10.w,
//                       crossAxisAlignment: WrapCrossAlignment.start,
//                       children: controller.alphaPackageList
//                           .map((NftPackageModel nftPackageModel) => Container(
//                                 width: getWidth(0.44),
//                                 padding: EdgeInsets.all(8.w),
//                                 decoration: BoxDecoration(
//                                     color: ColorUtility.bgColor,
//                                     gradient: LinearGradient(
//                                         colors: ColorUtility.borderButtonColor),
//                                     borderRadius: borderRadiuscircular(8.r)),
//                                 child: InkWell(
//                                   onTap: () {
//                                     // Routes.nftDetailScreen(nftPackageModel,
//                                     //     Get.arguments?["id"] ?? 0);
//                                   },
//                                   child: Column(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Container(
//                                           width: getWidth(0.46),
//                                           height: 106.h,
//                                           decoration: BoxDecoration(
//                                               border: borderCustom(),
//                                               gradient: LinearGradient(
//                                                   colors: ColorUtility
//                                                       .borderColor30opacity),
//                                               borderRadius:
//                                                   borderRadiuscircular(6.r)),
//                                           child: cachedNetworkImageCustom(
//                                               nftPackageModel.image,
//                                               fit: true)),
//                                       sizedboxheight(20.0),
//                                       Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             nftPackageModel.name,
//                                             style: StyleUtility
//                                                 .ts15white600SoroFBF8FF
//                                                 .copyWith(fontSize: 12.sp),
//                                           ),
//                                           sizedboxheight(10.h),
//                                           titleValueRowWidget("Price",
//                                               '\$${nftPackageModel.price}'),
//                                           sizedboxheight(10.h),
//                                           titleValueRowWidget(
//                                               nftPackageModel.purchased
//                                                   ? "Expire"
//                                                   : "Validity",
//                                               nftPackageModel.expireDate),
//                                           sizedboxGetheight(0.03),
//                                           CustomButton(
//                                             buttonType:
//                                                 nftPackageModel.isDisable
//                                                     ? ButtonType.disableType
//                                                     : null,
//                                             buttonText: nftPackageModel
//                                                     .purchased
//                                                 ? AppStrings.buttonSubscribed
//                                                 : AppStrings.buttonBuy,
//                                             width: getWidth(0.38),
//                                             height: 32.h,
//                                             fontsize: 14.sp,
//                                             borderRadius: 4.r,
//                                             onTap: () {
//                                               Routes.nftDetailScreen(
//                                                   nftPackageModel,
//                                                   Get.arguments?["id"] ?? 0);
//                                             },
//                                           )
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ))
//                           .toList(),
//                     ),
//                   ),
//                 ),
//               ));
//   }
// }
