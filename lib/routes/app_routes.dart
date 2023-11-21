import 'package:get/get.dart';
import 'package:step_app/bindings/bottom_nav_bar_binding.dart';
import 'package:step_app/screens/bottomNavigation/bottom_navigation.dart';
import 'package:step_app/screens/auth/intro/intro_screen.dart';
import 'package:step_app/screens/bottomNavigation/settings/edit_profile/edit_profile_screen.dart';
import 'package:step_app/screens/bottomNavigation/settings/help_and_support_screen.dart';
import 'package:step_app/screens/bottomNavigation/settings/howItWork/how_it_work_screen.dart';
import 'package:step_app/screens/bottomNavigation/settings/matching_bonus/matching_bonus_screen.dart';
import 'package:step_app/screens/bottomNavigation/settings/privacyPolicy/privacy_policy_screen.dart';
import 'package:step_app/screens/bottomNavigation/settings/referralSystem/referral_system_screen.dart';
import 'package:step_app/screens/bottomNavigation/settings/setting/setting_screen.dart';
import 'package:step_app/screens/bottomNavigation/settings/termCondition/term_condition_screen.dart';
import 'package:step_app/screens/auth/splash/splash_screen.dart';
import 'package:step_app/routes/route_name.dart';

class Routes {
  static final List<GetPage<dynamic>> getPages = [
    GetPage(
      name: RouteName.splashScreen,
      page: () => const SplashScreen(),
      popGesture: true,
      // binding: LoginBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.introScreen,
      page: () => const IntroScreen(),
      popGesture: true,
      // binding: LoginBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.bottomBarScreen,
      page: () => const BottomNavigationScreen(),
      popGesture: true,
      binding: BottomNavBarBindings(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.settingScreen,
      page: () => const SettingScreen(),
      popGesture: true,
      // binding: LoginBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.termConditionScreen,
      page: () => const TermConditionScreen(),
      popGesture: true,
      // binding: LoginBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.howItWorkScreen,
      page: () => const HowItWorkScreen(),
      popGesture: true,
      // binding: LoginBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.privacyPolicyScreen,
      page: () => const PrivacyPolicyScreen(),
      popGesture: true,
      // binding: LoginBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.referralSystemScreen,
      page: () => const ReferralSystemScreen(),
      popGesture: true,
      // binding: LoginBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.matchingBonusScreen,
      page: () => const MatchingBonusScreen(),
      popGesture: true,
      // binding: LoginBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.editProfileScreen,
      page: () => const EditProfileScreen(),
      popGesture: true,
      // binding: LoginBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.helpAndSupportScreen,
      page: () => const HelpAndSupportScreen(),
      popGesture: true,
      // binding: LoginBinding(),
      showCupertinoParallax: true,
    ),
  ];

  static Future<void> splashScreen() async {
    return await Get.toNamed(RouteName.splashScreen);
  }

  static Future<void> introScreen() async {
    return await Get.offAllNamed(RouteName.introScreen);
  }

  static Future<void> bottomBarScreen() async {
    return await Get.offAllNamed(RouteName.bottomBarScreen);
  }

  static Future<void> settingScreen() async {
    return await Get.toNamed(RouteName.settingScreen);
  }

  static Future<void> termConditionScreen() async {
    return await Get.toNamed(RouteName.termConditionScreen);
  }

  static Future<void> howItWorkScreen() async {
    return await Get.toNamed(RouteName.howItWorkScreen);
  }

  static Future<void> privacyPolicyScreen() async {
    return await Get.toNamed(RouteName.privacyPolicyScreen);
  }

  static Future<void> referralSystemScreen() async {
    return await Get.toNamed(RouteName.referralSystemScreen);
  }

  static Future<void> matchingBonusScreen() async {
    return await Get.toNamed(RouteName.matchingBonusScreen);
  }

  static Future<void> editProfileScreen() async {
    return await Get.toNamed(RouteName.editProfileScreen);
  }

  static Future<void> helpAndSupportScreen() async {
    return await Get.toNamed(RouteName.helpAndSupportScreen);
  }
}

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:step_app/bottomNavigation/bottom_navigation.dart';
// import 'package:step_app/dashboard/dashboard_screen_provider.dart';
// import 'package:step_app/modules/intro/intro_screen.dart';
// import 'package:step_app/modules/settings/edit_profile/edit_profile_screen.dart';
// import 'package:step_app/modules/settings/help_and_support_screen.dart';
// import 'package:step_app/modules/settings/howItWork/how_it_work_screen.dart';
// import 'package:step_app/modules/settings/matching_bonus/matching_bonus_screen.dart';
// import 'package:step_app/modules/settings/privacyPolicy/privacy_policy_screen.dart';
// import 'package:step_app/modules/settings/referralSystem/referral_system_screen.dart';
// import 'package:step_app/modules/settings/setting/setting_screen.dart';
// import 'package:step_app/modules/settings/termCondition/term_condition_screen.dart';
// import 'package:step_app/routes/route_name.dart';

// class AppRoute {
//   static Route<dynamic> generateRoute(RouteSettings settings) {
//     switch (settings.name) {
//       case RouteName.introScreen:
//         return MaterialPageRoute(builder: (context) => const IntroScreen());

//       case RouteName.bottomBarScreen:
//         return MaterialPageRoute(
//             builder: (context) => ChangeNotifierProvider(
//                   create: (_) => DashBoardScreenProvider(),
//                   child: const BottomNavigationWidget(),
//                 ));

//       case RouteName.settingScreen:
//         return MaterialPageRoute(builder: (context) => const SettingScreen());

//       case RouteName.howItWorkScreen:
//         return MaterialPageRoute(builder: (context) => const HowItWorkScreen());

//       case RouteName.termConditionScreen:
//         return MaterialPageRoute(
//             builder: (context) => const TermConditionScreen());

//       case RouteName.privacyPolicyScreen:
//         return MaterialPageRoute(
//             builder: (context) => const PrivacyPolicyScreen());

//       case RouteName.referralSystemScreen:
//         return MaterialPageRoute(
//             builder: (context) => const ReferralSystemScreen());
//       case RouteName.matchingBonusScreen:
//         return MaterialPageRoute(
//             builder: (context) => const MatchingBonusScreen());
//       case RouteName.editProfileScreen:
//         return MaterialPageRoute(
//             builder: (context) => const EditProfileScreen());
//       case RouteName.helpAndSupportScreen:
//         return MaterialPageRoute(
//             builder: (context) => const HelpAndSupportScreen());

//       default:
//         return MaterialPageRoute(builder: (context) => const IntroScreen());
//     }
//   }
// }
