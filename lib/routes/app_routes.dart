import 'package:get/get.dart';
import 'package:step_app/bindings/bottom_nav_bar_binding.dart';
import 'package:step_app/bindings/connectwallet_binding.dart';
import 'package:step_app/bindings/htmlview_binding.dart';
import 'package:step_app/bindings/splash_binding.dart';
import 'package:step_app/bindings/term_condition_binding.dart';
import 'package:step_app/screens/bottomNavigation/bottom_navigation.dart';
import 'package:step_app/screens/auth/connect%20wallet/connectwallet_screen.dart';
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
import 'package:step_app/widgets/htmlview/htmlview_screen.dart';

class Routes {
  static final List<GetPage<dynamic>> getPages = [
    GetPage(
      name: RouteName.splashScreen,
      page: () => SplashScreen(),
      popGesture: true,
      binding: SplashBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.connectWalletScreen,
      page: () => ConnectWalletScreen(),
      popGesture: true,
      binding: ConnectWalletBinding(),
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
      binding: TermConditionBinding(),
      showCupertinoParallax: true,
    ),
    GetPage(
      name: RouteName.htmViewScreen,
      page: () => HtmlViewScreen(),
      popGesture: true,
      binding: HtmlViewBinding(),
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

  static Future<void> connectWalletScreen() async {
    return await Get.offAllNamed(RouteName.connectWalletScreen);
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

  static Future<void> htmViewScreen() async {
    return await Get.toNamed(RouteName.htmViewScreen);
  }
}
