// // ignore_for_file: prefer_const_constructors_in_immutables

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:step_app/screens/bottomNavigation/nft_packages/nft_package_controller.dart';
// import 'package:step_app/screens/bottomNavigation/nft_packages/nft_package_widgets.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/widgets/appbars/common_appbar.dart';
// import 'package:step_app/widgets/no_data_found.dart';

// class NftPackagesScreen extends StatefulWidget {
//   NftPackagesScreen({Key? key}) : super(key: key);

//   @override
//   State<NftPackagesScreen> createState() => _NftPackagesScreenState();
// }

// class _NftPackagesScreenState extends State<NftPackagesScreen> with NFTWidgets {
//   final NftPackagesController controller = Get.find();

//   @override
//   void initState() {
//     super.initState();
//     controller.tabCurrentIndex.value = 0;
//     controller.refreshPage();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: appbarOnlyTitleCenter("Subscriptions"),
//       body: Obx(() => controller.isLoading.value
//           ? circleProgressIndCustom()
//           : controller.packageListAlpha.isNotEmpty
//               ? Column(
//                   children: [
//                     SizedBox(
//                       height: 16,
//                     ),
//                     Container(
//                       width: double.infinity,
//                     ),
//                     tabbarCustomNFT(controller),
//                     sizedboxheight(24),
//                     // tabViewWidgetNFT(controller.tabCurrentIndex.value == 0
//                     //     ? controller.packageListBasic
//                     //     : controller.packageListAlpha),

//                     controller.tabCurrentIndex.value == 0
//                         ? tabViewWidgetNFT(controller.packageListBasic, 0)
//                         : tabViewWidgetNFT(controller.packageListAlpha, 1)
//                   ],
//                 )
//               : Column(
//                   children: [
//                     SizedBox(
//                       height: 16,
//                     ),
//                     Container(
//                       width: double.infinity,
//                     ),
//                     tabViewWidgetNFT(controller.packageListBasic, 0)
//                   ],
//                 )),
//     );
//   }
// }
