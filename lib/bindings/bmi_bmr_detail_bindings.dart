import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';

class BmiBmrDetailBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=> ActivitiesController());
  }
}