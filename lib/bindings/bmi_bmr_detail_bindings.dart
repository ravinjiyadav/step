import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi__bmr_detail/bmi_bmr_detail_controller.dart';

class BmiBmrDetailBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=> BmiBmrDetailController());
  }
}