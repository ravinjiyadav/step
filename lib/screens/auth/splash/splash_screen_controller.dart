import 'dart:async';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:step_app/user_controller/user_controller.dart';

class SplashScreenController extends GetxController {
  Timer? timer;

  @override
  void onInit() {
    super.onInit();

    _redirect(3000);
    // _redirect(111115500);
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

        final UserController userController = Get.find();

        await userController.alreadyLoginCheck();
      },
    );
  }

  @override
  void onClose() {
    super.onClose();
    timer?.cancel();
  }
}
