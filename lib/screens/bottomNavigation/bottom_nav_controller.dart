// ignore_for_file: prefer_const_constructors
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_screen.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen.dart';
import 'package:step_app/screens/bottomNavigation/leaderboard/leaderboard_controller.dart';
import 'package:step_app/screens/bottomNavigation/leaderboard/leaderboard_screen.dart';
import 'package:step_app/screens/bottomNavigation/nft_packages/nft_packages_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/wallet_screen.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/dialogs.dart';
import 'forecast/forecast_controller.dart';
import 'forecast/forecast_screen.dart';

class BottomNavBarController extends GetxController {
  BottomNavBarController() {
    bottomNavBarCurrentIndex.value = Get.arguments?["index"] ?? 0;
  }
  RxInt bottomNavBarCurrentIndex = 0.obs;

  RxList bottombarScreensList = [
    DashBoardScreen(),
    ActivitiesScreen(),
   // LeaderBoardScreen(),
    WalletScreen(),
    deviceTypeIsIos()
        ? ForecastScreen(isComeFromBottomNavBar: true)
        : NftPackagesScreen() //  ios -- android
  ].obs;

  onitemtap(index) {
    bottomNavBarCurrentIndex = index;
  }

  Future<void> onTapBottomNavItem(int index) async {
    bottomNavBarCurrentIndex.value = index;
    if (bottomNavBarCurrentIndex.value == 0) {
      // final DashboardController dashboardController = Get.find();
      // dashboardController.refreshPage();

      //   closeTimers('closeAll');
    } else if (bottomNavBarCurrentIndex.value == 1) {
      final ActivitiesController activitiesController = Get.find();
      await activitiesController.refreshPage();
    } else if (bottomNavBarCurrentIndex.value == 2) {
      // final LeaderBoardController leaderBoardController = Get.find();
      // await leaderBoardController.refreshPage();
      final WalletController walletController = Get.find();
      await walletController.refreshPage();
    } else if (bottomNavBarCurrentIndex.value == 3) {
      if (deviceTypeIsIos()) {
        final ForecastController forecastController = Get.find();
        await forecastController.userforecast();
      } else {
        // final NftPackagesController nftPackagesController = Get.find();
        // await nftPackagesController.refreshPage();
      }
    }
  }

  Future<bool> onbottomBackClick(context) async {
    if (bottomNavBarCurrentIndex.value == 0) {
      bool a = await onWillPopExistApp(context);

      return Future(() => a);
    } else {
      bottomNavBarCurrentIndex.value = 0;
      return Future(() => false);
    }
  }

  String deviceName = "";
  String deviceId = "";

  Future<void> updateFcmToken() async {
    deviceName = await CommonMethod.getDeviceName();
    deviceId = await CommonMethod.getUniqueDeviceId();

    AppLogger.logD("Device Name is $deviceName");
    AppLogger.logD("Mobile id is  $deviceId");

    try {
      await FirebaseMessaging.instance.getToken().then((token) async {
        String fcmToken = token.toString();

        AppLogger.logD('fcm Token -->$fcmToken');

        var res = await ApiService.updateFcmToken({
          "fcm_token": fcmToken,
          "deviceName": deviceName,
          "deviceType": deviceTypeIsIos() ? "ios" : "android",
          "deviceId": deviceId,
          "appVersion": deviceTypeIsIos()
              ? ApiEndPoint.iosAppVersion
              : ApiEndPoint.androidAppVersion,
        });
        AppLogger.logD('FCM Token update res -->$res');
      });
    } catch (e) {
      AppLogger.logD('FCM Token error-->$e');
    }
  }
}
