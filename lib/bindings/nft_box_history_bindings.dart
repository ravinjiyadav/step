import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_history/nft_box_history_controller.dart';

class NftBoxHistoryBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NftBoxHistoryController());
  }
}
