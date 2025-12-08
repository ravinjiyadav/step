import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/send_coin/emailVerify/credit_otp_verify_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/send_coin/send_coin_controller.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdraw_controller.dart';

class SendCoinBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SendCoinController());
  }
}

class CreditOtpVerifyBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CreditVerifyOtpController());
  }
}


