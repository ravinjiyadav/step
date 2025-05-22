import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/nft_box_detail_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';

class NftBoxDetailBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NftBoxDetailController());
    Get.lazyPut(() => CryptoController(),fenix: true);
  }
}
