// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
// import 'package:step_app/screens/bottomNavigation/ldp_module/ldp_qrcode_showing_dialog.dart';
// import 'package:step_app/screens/drawer_menu/event/event_controller.dart';
// import 'package:step_app/utilities/app_strings.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/widgets/buttons/button.dart';
// import 'package:step_app/widgets/no_data_found.dart';

// class LDPTwoWidget extends StatelessWidget {
//   final EventController controller;

//   const LDPTwoWidget({super.key, required this.controller});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Obx(() => controller.ldp2DataLoading.value == true
//           ? Center(
//               child: Center(
//               child: circleProgressIndCustom(),
//             ))
//           : Center(
//               child: controller.ldpTwoQualifyUserModel.value.qrCodeBtnEnable
//                   ? Button(
//                       onPressed: () {
//                         // showdialogLdpQrCodeView("",
//                         //   controller.ldpTwoQualifyUserModel.value.qrCode,
//                         //
//                         // );

//                         showdialogLdpQrCodeViewNew(
//                           "LDP 2",
//                           controller.ldpTwoQualifyUserModel.value.qrCode,
//                           controller.ldpTwoQualifyUserModel.value.qrGenratedDate,
//                         );
//                       },
//                       buttonName: AppStrings.buttonGetQRCode,
//                       // btnWidth: 105.w,
//                       // btnHeight: 35.h,
//                       // btnfontsize: 11.5.sp,
//                       btnWidth: 120.w,
//                       btnHeight: 45.h,
//                       // btnfontsize: 11.5.sp,
//                       btnfontsize: 12.sp,
//                       borderRadius: borderRadiuscircular(10.r),
//                     )
//                   : noDataFound(text: 'You are not qualified for LDP program'),
//             )),
//     );
//   }
// }
