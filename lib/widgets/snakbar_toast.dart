// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// // toast
// showToast(String msg, {Color color = Colors.red}) {
//   final snackBar = SnackBar(
//     content: Text(
//       msg,
//       style: TextStyle(color: Colors.white, fontSize: 16),
//     ),
//     backgroundColor: color,

//     duration: Duration(seconds: 3),
//     behavior: SnackBarBehavior.floating,
//     // Makes the SnackBar float above other widgets
//     margin: EdgeInsets.only(
//       bottom: 30.0, // Margin from the bottom
//       left: 20.0, // Margin from the left
//       right: 20.0, // Margin from the right
//     ),
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.circular(10), // Optional: Rounded corners
//     ),
//   );

//   ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
//   ScaffoldMessenger.of(Get.context!).showSnackBar(snackBar);
// }
