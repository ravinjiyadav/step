import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/bottomNavigation/bottom_nav_bar_widget.dart';
import 'package:step_app/screens/bottomNavigation/bottom_nav_controller.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> with WidgetsBindingObserver{
  final BottomNavBarController controller = Get.find();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance!.addObserver(this);// for onResume
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => WillPopScope(
          onWillPop: () {
            return controller.onbottomBackClick(context);
          },
          child: Scaffold(
            body: controller.bottombarScreensList[
                controller.bottomNavBarCurrentIndex.value],
            bottomNavigationBar: bottomNavBarPagewidget(
              controller,
            ),
          ),
        ));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Handle onResume event
      AppLogger.logD('App has resumed on bottom bar');
      AppLogger.logD('App has resumed ${context.read<DashBoardScreenProvider>().totalSteps}');

      context.read<DashBoardScreenProvider>().onResumeApp();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}

// class BottomNavigationWidget extends StatefulWidget {
//   const BottomNavigationWidget({super.key});

//   @override
//   State<BottomNavigationWidget> createState() => _BottomNavigationWidgetState();
// }

// class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {

//   int _selectedTab = 0;

//   final List _pages = [



//     DashBoardScreen(),

//     Center(
//       child: Text("About"),
//     ),
//     Center(
//       child: Text("Products"),
//     ),
//     Center(
//       child: Text("Contact"),
//     ),
//   ];

//   _changeTab(int index) {
//     setState(() {
//       _selectedTab = index;
//     });
//   }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: _pages[_selectedTab],
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.black,
//         currentIndex: _selectedTab,
//         onTap: (index) => _changeTab(index),
//         selectedItemColor: ColorUtility.colorFBF8FF,
//         unselectedItemColor: ColorUtility.color999999,
//         showUnselectedLabels: true,

//         type: BottomNavigationBarType.fixed,


//         selectedLabelStyle: StyleUtility.bottomTabTextStyle.copyWith(
//           fontSize: 10
//         ),

//         // iconSize: 40,
//         //
//         // elevation: 5


//         items: [

//           BottomNavigationBarItem(
//               icon: Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Image.asset(

//                   _selectedTab == 0 ?
//                   ImageUtility.selectDashboardIcon:
//                   ImageUtility.unselectDashboardIcon,
//                   width: 22,
//                 ),
//               ),
//               label: "Dashboard"),

//           BottomNavigationBarItem(
//               icon: Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Image.asset(

//                   _selectedTab == 1 ?
//                   ImageUtility.selectActivityIcon:
//                   ImageUtility.unselectActivityIcon,
//                   width: 22,
//                 ),
//               ),
//               label: "Activity"),


//           BottomNavigationBarItem(
//               icon: Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Image.asset(

//                   _selectedTab == 2 ?
//                   ImageUtility.selectLeaderboardIcon:
//                   ImageUtility.unselectLeaderboardIcon,
//                   width: 22,
//                 ),
//               ),
//               label: "Leaderboard"),

//           BottomNavigationBarItem(
//               icon: Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Image.asset(

//                   _selectedTab == 3 ?
//                   ImageUtility.selectNftPackageIcon:
//                   ImageUtility.unselectNftPackageIcon,
//                   width: 22,
//                 ),
//               ),
//               label: "NFT Package"),





//         ],
//       ),

//     );
//   }
// }

