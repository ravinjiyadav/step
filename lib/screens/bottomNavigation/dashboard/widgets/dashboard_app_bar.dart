// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/networking/api_end_point.dart';
// import 'package:step_app/routes/app_routes.dart';
// import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_controller.dart';
// import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
// import 'package:step_app/user_controller/user_controller.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/image_utility.dart';
//
// class DashboardAppBar extends StatelessWidget {
//   final UserController userController;
//   final DashboardController dashboardController;
//   final EditProfileController editProfileController;
//
//   const DashboardAppBar(
//       {super.key,
//       required this.userController,
//       required this.dashboardController,
//       required this.editProfileController});
//
//   onNotificationClick() {
//     Routes.notificationListScreen().then((value) {
//       dashboardController.getNotificationCount();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         InkWell(
//           onTap: () {
//             Routes.drawerMenuScreen();
//           },
//           child: SizedBox(
//             width: 28.w,
//             child: Image.asset(
//               ImageUtility.menuIcon,
//             ),
//           ),
//         ),
//         Obx(
//           () => Row(
//             children: [
//               sizedboxWidth(15),
//               userController.userData.value.bnbAddress != ""
//                   ? getAddreeLast4digitWidget(
//                       userController.userData.value.bnbAddress)
//                   : SizedBox(),
//               sizedboxWidth(15),
//               GestureDetector(
//                 onTap: () {
//                   onNotificationClick();
//                 },
//                 child: Stack(
//                   alignment: Alignment.topRight,
//                   children: [
//                     IconButton(
//                       icon: Icon(
//                         Icons.notifications,
//                         size: 35,
//                         color: Colors.white,
//                       ),
//                       onPressed: () {
//                         onNotificationClick();
//                       },
//                     ),
//                     dashboardController.notificationCount.value > 0
//                         ? Positioned(
//                             right: 6,
//                             top: 6,
//                             child: Container(
//                               padding: EdgeInsets.all(5),
//                               decoration: BoxDecoration(
//                                 shape: BoxShape.circle,
//                                 color: Colors.red,
//                               ),
//                               constraints: BoxConstraints(
//                                 minWidth: 20.w,
//                                 minHeight: 20.w,
//                               ),
//                               child: Text(
//                                 "${dashboardController.notificationCount.value}",
//                                 // Replace '3' with your unread count variable
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                                 textAlign: TextAlign.center,
//                               ),
//                             ),
//                           )
//                         : SizedBox(),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 width: 5.w,
//               ),
//               Container(
//                 width: 36.h,
//                 height: 36.h,
//                 decoration: BoxDecoration(
//                     border: borderCustom(),
//                     borderRadius: borderRadiuscircular(18.h)),
//                 child: ClipRRect(
//                   borderRadius: borderRadiuscircular(20.h),
//                   child: InkWell(
//                     onTap: () {
//                       Routes.editProfileScreen();
//                     },
//                     child: cachedNetworkImageCustom(
//                         ApiEndPoint.imageBaseURLProfilePic +
//                             editProfileController
//                                 .userProfileData.value.profilePicName,
//                         errorIcon: Icons.person),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         )
//       ],
//     );
//   }
// }
