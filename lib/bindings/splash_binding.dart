import 'package:get/get.dart';
import 'package:step_app/screens/auth/splash/splash_screen_controller.dart';

class SplashBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashScreenController());
  }
}
