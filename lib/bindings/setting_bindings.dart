import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/setting/setting_controller.dart';

class SettingBindings implements Bindings{
  @override
  void dependencies() {
Get.lazyPut(() => SettingController());

  }

}