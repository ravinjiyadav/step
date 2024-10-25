import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/nft_package_detail/nft_package_detail_controller.dart';
import 'package:step_app/screens/bottomNavigation/nft_packages/nft_package_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';

class NFTDetailBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NFTDetailController());
    Get.lazyPut(() => NftPackagesController());
    Get.lazyPut(() => CryptoController());
  }
}
