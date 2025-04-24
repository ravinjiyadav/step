// // ignore_for_file: use_super_parameters

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:step_app/screens/bottomNavigation/leaderboard/leaderboard_controller.dart';
// import 'package:step_app/screens/bottomNavigation/leaderboard/leaderboard_widgets.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/utilities/text_size_utility.dart';
// import 'package:step_app/widgets/appbars/common_appbar.dart';

// class LeaderBoardScreen extends StatelessWidget {
//   LeaderBoardScreen({Key? key}) : super(key: key);
//   final LeaderBoardController controller = Get.find();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: appbarOnlyTitleCenter("Leaderboard",
//           isBackBtnShow: true, centerTitle: false),
//       body: Container(
//         padding:
//             EdgeInsets.symmetric(horizontal: TextSizeUtility.scafoldPadding),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             sizedboxheight(16.0),
//             Obx(
//               () => Text(
//                 controller.leaderboardList.length < 20
//                     ? "Top ${controller.leaderboardList.length} Users"
//                     : "Top 20 Users",
//                 style: StyleUtility.ts16white700SoroFBF8FF,
//               ),
//             ),
//             sizedboxheight(16.0),
//             leaderBoardList(controller)
//           ],
//         ),
//       ),
//     );
//   }
// }
