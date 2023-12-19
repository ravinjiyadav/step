import 'package:get/get.dart';
import 'package:step_app/screens/auth/connect%20wallet/connectwallet_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';

class ConnectWalletBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ConnectWalletController());

    Get.lazyPut(() => CryptoController());
  }
}
