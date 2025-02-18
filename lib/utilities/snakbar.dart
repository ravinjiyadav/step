// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:step_app/utilities/style_utility.dart';

// bool isSnackbarActive = false;
// showSnakBarBottomCustomRed(String text) {
//   if (isSnackbarActive == true) {
//     return;
//   }
//   isSnackbarActive = true;

//   return ScaffoldMessenger.of(Get.context!)
//       .showSnackBar(SnackBar(

//           backgroundColor: Colors.red,
//           duration: const Duration(seconds: 4),
//           onVisible: () {},
//           content: Text(
//             text,
//             style: StyleUtility.ts14white400Soro.copyWith(color: Colors.white),
//           )))
//       .closed
//       .then((SnackBarClosedReason reason) {
//     // snackbar is now closed.
//     isSnackbarActive = false;
//   });
// }
