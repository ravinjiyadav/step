import 'dart:async';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:step_app/routes/app_routes.dart';

class SplashScreenController extends GetxController {
  Timer? timer;

  @override
  void onInit() {
    super.onInit();

    _redirect(2500);
  }

  Future<void> _redirect(timemillisecond) async {
    timer = Timer(
      Duration(milliseconds: timemillisecond),
      () async {
        await SystemChrome.setEnabledSystemUIMode(
          SystemUiMode.manual,
          overlays: [
            SystemUiOverlay.top,
            SystemUiOverlay.bottom,
          ],
        );

        await alreadyLoginCheck();
      },
    );
  }

  alreadyLoginCheck() async {
    //
    Routes.connectWalletScreen();
    //
    SharedPreferences pref = await SharedPreferences.getInstance();

    final bool allreadyLogin = pref.getBool('allreadyLogin') ?? false;

    await Future.delayed(const Duration(milliseconds: 20));
    if (allreadyLogin) {
      // final UserController userController = Get.find();
      // userController.getUserData();
      // Routes.bottomNavigationScreen();
    } else {
      // Routes.loginScreen();
    }
  }

  @override
  void onClose() {
    super.onClose();
    timer?.cancel();
  }
}
