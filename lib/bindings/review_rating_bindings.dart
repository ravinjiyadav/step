import 'package:get/instance_manager.dart';
import 'package:step_app/screens/drawer_menu/review_rating_page/review_rating_controller.dart';

class ReviewRatingBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ReviewRatingController());
  }
}
