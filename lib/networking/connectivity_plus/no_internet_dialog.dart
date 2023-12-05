// // ignore_for_file: use_build_context_synchronously, avoid_print
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/networking/connectivity_plus/connectivity_plus_controller.dart';
// import 'package:step_app/utilities/color_utility.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/image_utility.dart';

// bool canPress = true;
// bool alertDiloagInternetOpen = false;
// // show dialog screenshot
// Future<bool> noInternetErrorDialog() async {
//   if (alertDiloagInternetOpen == true) {
//     printDebugCustom('dilaog get.back run');
//     Get.back();
//   }
//   alertDiloagInternetOpen = true;

//   final showPopUp = await showDialog(
//     context: Get.context!,
//     barrierDismissible: false,
//     builder: (BuildContext context) {
//       return WillPopScope(
//         onWillPop: () {
//           return Future(() => true); // back enable
//           // return Future(() => false);
//         },
//         child: AlertDialog(
//           // key: alertDialogInternetKey,
//           backgroundColor: ColorUtility.bgColor,
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
//           content: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               SizedBox(
//                   width: 200.h,
//                   height: 150.h,
//                   child: ClipRRect(
//                     borderRadius: borderRadiuscircular(8.r),
//                     child: Image.asset(
//                       ImageUtility.noInternetImage,
//                       fit: BoxFit.fill,
//                     ),
//                   )),
//               const SizedBox(height: 10),
//               const Text(
//                 "Whoops!",
//                 style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: Colors.white),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 16.h),
//               const Text(
//                 "No internet connection found.",
//                 style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     color: Colors.white70),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 8.h),
//               Text(
//                 "Check your connection and try again.",
//                 style: TextStyle(fontSize: 12.sp, color: Colors.white70),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 16.h),
//               ElevatedButton(
//                 child: const Text("Try Again"),
//                 onPressed: () async {
//                   if (canPress == true) {
//                     canPress = false;
//                     ConnectivityPlusController connectivityPlusController =
//                         Get.find();
//                     bool? isOnline = await connectivityPlusController
//                         .dialogTryAgainBtnClick();
//                     if (isOnline == true) {
//                       Navigator.of(Get.context!).pop(true);
//                     }
//                     await Future.delayed(const Duration(seconds: 5));
//                     canPress = true;
//                   }
//                 },
//               )
//             ],
//           ),
//         ),
//       );
//     },
//   ).then((val) {
//     alertDiloagInternetOpen = false;
//   });

//   return showPopUp ?? 0;
// }
