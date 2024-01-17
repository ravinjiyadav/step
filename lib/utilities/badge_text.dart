// // // ignore_for_file: prefer_const_constructors

// // ignore_for_file: prefer_const_constructors

// import 'package:flutter/material.dart';
// import 'package:badges/badges.dart' as badges;
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/graident_text.dart';
// import 'package:step_app/utilities/style_utility.dart';

// Widget badgeIconChatWidget() {
//   return badges.Badge(
//     position: badges.BadgePosition.topEnd(top: -10, end: -12),
//     showBadge: true,
//     ignorePointer: false,
//     onTap: () {},
//     badgeContent: Text(
//       '10+',
//       style: StyleUtility.ts12white300Soro.copyWith(fontSize: 9.sp),
//     ),
//     badgeAnimation: badges.BadgeAnimation.rotation(
//       animationDuration: Duration(seconds: 1),
//       colorChangeAnimationDuration: Duration(seconds: 1),
//       loopAnimation: false,
//       curve: Curves.fastOutSlowIn,
//       colorChangeAnimationCurve: Curves.easeInCubic,
//     ),
//     badgeStyle: badges.BadgeStyle(
//       shape: badges.BadgeShape.square,
//       // badgeColor: const Color.fromRGBO(33, 150, 243, 1),
//       padding: EdgeInsets.all(2),
//       borderRadius: BorderRadius.circular(4),
//       borderGradient:
//           badges.BadgeGradient.linear(colors: [Colors.red, Colors.black]),
//       badgeGradient: badges.BadgeGradient.linear(
//         colors: [
//           Color(0xFF53CFD2),
//           Color(0xFFC8219C),
//           Color(0xFF5C65E1),
//         ],
//         begin: Alignment.topCenter,
//         end: Alignment.bottomCenter,
//       ),
//       elevation: 0,
//     ),
//     child: Icon(Icons.chat, size: 23.sp),
//   );
// }

// // Widget badgeText(String text, String badgeCount) {
// //   return badges.Badge(
// //     position: badges.BadgePosition.topEnd(top: -12, end: -14),
// //     // showBadge: true,
// //     // ignorePointer: false,
// //     onTap: () {},
// //     badgeContent: Text(
// //       badgeCount,
// //       style: StyleUtility.ts16white600SoroFBFBFF,
// //     ),
// //     badgeAnimation: const badges.BadgeAnimation.rotation(
// //       animationDuration: Duration(seconds: 1),
// //       colorChangeAnimationDuration: Duration(seconds: 1),
// //       loopAnimation: false,
// //       curve: Curves.fastOutSlowIn,
// //       colorChangeAnimationCurve: Curves.easeInCubic,
// //     ),
// //     badgeStyle: badges.BadgeStyle(
// //       shape: badges.BadgeShape.square,
// //       badgeColor: Colors.green,
// //       // padding: const EdgeInsets.all(5),
// //       borderRadius: BorderRadius.circular(4),
// //       // borderSide: const BorderSide(color: Colors.white, width: 2),
// //       // borderGradient:
// //       //     const badges.BadgeGradient.linear(colors: [Colors.red, Colors.black]),
// //       // badgeGradient: const badges.BadgeGradient.linear(
// //       //   colors: [Colors.blue, Colors.yellow],
// //       //   begin: Alignment.topCenter,
// //       //   end: Alignment.bottomCenter,
// //       // ),
// //       elevation: 0,
// //     ),
// //     child: Row(
// //       children: [
// //         Icon(
// //           Icons.chat,
// //           size: 23.sp,
// //         ),
// //         sizedboxWidth(7),
// //         GradientText(
// //           text,
// //           style: StyleUtility.ts14white400Soro,
// //           gradient: const LinearGradient(colors: [
// //             Color(0xFF53CFD2),
// //             Color(0xFFC8219C),
// //             Color(0xFF5C65E1),
// //           ]),
// //         ),
// //       ],
// //     ),
// //   );
// // }


// // // Widget badgeText(String text, String badgeCount) {
// // //   return badges.Badge(
// // //     position: badges.BadgePosition.topEnd(top: -10, end: -12),
// // //     showBadge: true,
// // //     ignorePointer: false,
// // //     onTap: () {},
// // //     badgeContent: const Icon(Icons.check, color: Colors.white, size: 10),
// // //     badgeAnimation: const badges.BadgeAnimation.rotation(
// // //       animationDuration: Duration(seconds: 1),
// // //       colorChangeAnimationDuration: Duration(seconds: 1),
// // //       loopAnimation: false,
// // //       curve: Curves.fastOutSlowIn,
// // //       colorChangeAnimationCurve: Curves.easeInCubic,
// // //     ),
// // //     badgeStyle: badges.BadgeStyle(
// // //       shape: badges.BadgeShape.square,
// // //       badgeColor: Colors.blue,
// // //       padding: const EdgeInsets.all(5),
// // //       borderRadius: BorderRadius.circular(4),
// // //       borderSide: const BorderSide(color: Colors.white, width: 2),
// // //       borderGradient:
// // //           const badges.BadgeGradient.linear(colors: [Colors.red, Colors.black]),
// // //       badgeGradient: const badges.BadgeGradient.linear(
// // //         colors: [Colors.blue, Colors.yellow],
// // //         begin: Alignment.topCenter,
// // //         end: Alignment.bottomCenter,
// // //       ),
// // //       elevation: 0,
// // //     ),
// // //     child: GradientText(
// // //       text,
// // //       style: StyleUtility.ts14white400Soro,
// // //       gradient: const LinearGradient(colors: [
// // //         Color(0xFF53CFD2),
// // //         Color(0xFFC8219C),
// // //         Color(0xFF5C65E1),
// // //       ]),
// // //     ),
// // //   );
// // // }



// //         // Container(
// //         //                   color: Colors.green,
// //         //                   child: Stack(
// //         //                     children: [
// //         //                       Text(
// //         //                         'Chat Support',
// //         //                         style: StyleUtility.soraRegular2F3034TextStyle
// //         //                             .copyWith(
// //         //                                 foreground: Paint()
// //         //                                   ..shader =
// //         //                                       ColorUtility.linearGradientText,
// //         //                                 fontSize:
// //         //                                     TextSizeUtility.textSize18.sp),
// //         //                       ),
// //         //                       Container(
// //         //                         padding: EdgeInsets.all(5),
// //         //                         decoration: BoxDecoration(
// //         //                             color: Colors.yellow,
// //         //                             borderRadius: BorderRadius.circular(20)),
// //         //                         child: Text(data.unreadMessages),
// //         //                       )
// //         //                     ],
// //         //                   ),
// //         //                 ),
