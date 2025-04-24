// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/logger/app_logger.dart';
// import 'package:step_app/screens/drawer_menu/event/widget/ldp_one_widget.dart';
// import 'package:step_app/screens/drawer_menu/event/widget/ldp_two_widget.dart';
// import 'package:step_app/utilities/color_utility.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/widgets/appbars/common_appbar.dart';

// import 'event_controller.dart';

// class EventScreen extends StatefulWidget {
//   const EventScreen({super.key});

//   @override
//   State<EventScreen> createState() => _EventScreenState();
// }

// class _EventScreenState extends State<EventScreen> {
//   EventController controller = Get.find();

//   @override
//   void initState() {
//     super.initState();

//     controller.getLdpOneQualifireDataApi();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: appbarOnlyTitleCenter("Events",
//           centerTitle: false, isBackBtnShow: true),
//       body: Column(
//         children: [
//           SizedBox(
//             height: 15.h,
//           ),
//           Obx(() => Container(
//                 width: getWidth(),
//                 margin: EdgeInsets.symmetric(horizontal: 16.w),
//                 height: 32.h,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     tabWidget(
//                       controller,
//                       0,
//                       'LDP 1',
//                     ),
//                     tabWidget(controller, 1, 'LDP 2')
//                   ],
//                 ),
//               )),

//           GetBuilder<EventController>(builder: (controller) =>  Expanded(
//               child: controller.tabCurrentIndex.value == 0
//                   ? LDPOneWidget(controller: controller)
//                   : LDPTwoWidget(controller: controller)))

//         ],
//       ),
//     );
//   }

//   Widget tabWidget(EventController controller, int tabIndex, String title) {
//     bool isCurrentTab = controller.tabCurrentIndex.value == tabIndex;
//     return InkWell(
//       onTap: () {
//         controller.tabCurrentIndex.value = tabIndex;

//         if (tabIndex == 0) {
//           AppLogger.logD("First tab");
//           controller.getLdpOneQualifireDataApi();
//         } else if (tabIndex == 1) {
//           AppLogger.logD("Second tab");
//           controller.getLdpTwoQualifireDataApi();
//         }
//       },
//       child: Container(
//         width: getWidth(0.44),
//         decoration: BoxDecoration(
//             gradient: isCurrentTab ? gradient : disableGradient,
//             color:
//                 isCurrentTab ? ColorUtility.whiteColor : ColorUtility.bgColor,
//             borderRadius: borderRadiuscircular(4.r)),
//         child: Center(
//           child: Text(
//             title,
//             style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w600,
//                 color: isCurrentTab
//                     ? ColorUtility.whiteColor
//                     : ColorUtility.colorDBDBDB .withValues(alpha:0.9)),
//           ),
//         ),
//       ),
//     );
//   }
// }
