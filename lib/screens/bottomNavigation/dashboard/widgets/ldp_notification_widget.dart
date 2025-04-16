// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/screens/bottomNavigation/dashboard/common_menu_header_controller.dart';
// import 'package:step_app/utilities/color_utility.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/utilities/text_size_utility.dart';
//
// class LdpNotificationWidget extends StatelessWidget {
//   const LdpNotificationWidget({
//     super.key,
//     required this.dashboardController,
//   });
//
//   final DashboardController dashboardController;
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<DashboardController>(builder: (controller) {
//       return Column(
//         children: [
//           //LDP 1
//           dashboardController.ldpOneQualifyUserModel.value
//                       .congratulationDialogAccess ||
//                   dashboardController
//                       .ldpTwoQualifyUserModel.value.congratulationDialogAccess
//               ? Container(
//                   margin: EdgeInsets.only(top: 5.sp),
//                   child: ShaderMask(
//                     blendMode: BlendMode.srcIn,
//                     shaderCallback: (bounds) => gradient.createShader(
//                       Rect.fromLTWH(0, 0, bounds.width, bounds.height),
//                     ),
//                     child: Text(
//                         "Congratulations! You are qualified for LDP program.",
//                         style: StyleUtility.inputTextStyle.copyWith(
//                             color: Colors.white,
//                             fontSize: TextSizeUtility.textSize14.sp),
//                         textAlign: TextAlign.center),
//                   ))
//               : SizedBox(),
//         ],
//       );
//     });
//   }
// }
