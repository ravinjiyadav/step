// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/logger/app_logger.dart';
// import 'package:step_app/screens/bottomNavigation/nft_package_detail/nft_package_detail_controller.dart';
// import 'package:step_app/screens/bottomNavigation/nft_package_detail/nft_package_detail_widget.dart';

// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/widgets/appbars/common_appbar.dart';
// import 'package:step_app/widgets/no_data_found.dart';

// class NFTDetailScreen extends StatelessWidget {
//   NFTDetailScreen({super.key});
//   final NFTDetailController controller = Get.find();
//   @override
//   Widget build(BuildContext context) {

//     int id = Get.arguments?["id"] ?? 0;
//     AppLogger.logD("Id is $id");
//     return Scaffold(
//       appBar: appbarOnlyTitleCenter("NFT Details",
//           centerTitle: false, isBackBtnShow: true),
//       body: SafeArea(
//           child: Stack(
//         children: [
//           Obx(
//             () => controller.isLoading.value
//                 ? circleProgressIndCustom()
//                 : SingleChildScrollView(
//                     child: Padding(
//                       padding: EdgeInsets.all(8.w),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           sizedboxheight(10.h),
//                           nftDetailData(controller),
//                           sizedboxheight(30.h),
//                           recentPurchase(controller.packageHistoryList)
//                         ],
//                       ),
//                     ),
//                   ),
//           ),
//           Obx(() => controller.isLoading1.value
//               ? circleProgressIndCustomDialogBehv()
//               : Container()),
//           Obx(() => controller.isLoadingMeta.value
//               ? circleProgressIndCustomDialogBehv()
//               : Container())
//         ],
//       )),
//     );
//   }
// }
