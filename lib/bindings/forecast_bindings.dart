import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/forecast/forecast_controller.dart';

class ForecastBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ForecastController());
  }
}
