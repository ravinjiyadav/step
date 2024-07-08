// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/screens/bottomNavigation/claim_reward/claim_reward_controller.dart';
// import 'package:step_app/screens/bottomNavigation/claim_reward/claim_reward_widget.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/image_utility.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/utilities/text_size_utility.dart';
// import 'package:step_app/widgets/appbars/common_appbar.dart';
// import 'package:step_app/widgets/buttons/custom_button.dart';
// import 'package:step_app/widgets/no_data_found.dart';

// class ClaimRewardScreen extends StatelessWidget {
//   ClaimRewardScreen({super.key});

//   final ClaimRewardController controller = Get.find();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: appbarOnlyTitleCenter("Redeem MNT Tokens",
//             isBackBtnShow: true, centerTitle: false),
//         body: SafeArea(
//             child: Padding(
//                 padding: EdgeInsets.all(8.w),
//                 child: Obx(() => controller.isLoading.value
//                     ? circleProgressIndCustom()
//                     : SingleChildScrollView(
//                         child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               sizedboxheight(16.0),
//                               SizedBox(
//                                 height: 10.h,
//                               ),
//                               Container(
//                                 alignment: Alignment.center,
//                                 child: Image.asset(
//                                     ImageUtility.claimRewardImage,
//                                     width: MediaQuery.of(context).size.width),
//                               ),
//                               SizedBox(
//                                 height: 24.h,
//                               ),
//                               Align(
//                                 alignment: Alignment.centerLeft,
//                                 child: Text(
//                                   "MNT Token You Earned ",
//                                   style: StyleUtility.soraBoldE8E8E8TextStyle
//                                       .copyWith(
//                                           fontSize:
//                                               TextSizeUtility.textSize16.sp),
//                                 ),
//                               ),
//                               sizedboxheight(15.h),
//                               stepMintTotalStepsClaim(controller),
//                               sizedboxheight(15),
//                               stepMintDurationClaim(controller),
//                               sizedboxheight(35),
//                               CustomButton(
//                                 buttonText: "Claim Now",
//                                 onTap: () {
//                                   controller.claimNowBtnClick();
//                                 },
//                               ),
//                               sizedboxheight(20),
//                               nftRewardList(controller
//                                   .claimRewardData.value.nftRewardedList)
//                             ]),
//                       )))));
//   }
// }
