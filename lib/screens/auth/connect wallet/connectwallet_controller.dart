import 'package:get/get.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/encrypt_hash.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';

class ConnectWalletController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool termCondCheckBox = true.obs;

  Future<void> connectWalletBtnClick() async {
    if (termCondCheckBox.value == false) {
      CommonMethod.showSuccessToast(
          msg: "Please Check Terms & Condition and Privacy Policy",
          isSuccess: false);
    }

    //
// connect wallet code
    // final CryptoController cryptoPaymentController = Get.find();

    // String? metamaskAddress = await cryptoPaymentController.metamaskConnect();

    // if (metamaskAddress == null) {
    //   CommonMethod.showSuccessToast(msg: "Please Re-connect");
    //   return;
    // }
    // print('metamaskAddress----$metamaskAddress');

    // String encrypted = encryptAESCryptoJS(metamaskAddress, "ASZFGKJKLASDHGHJ");
    // String encrypted = encryptAESCryptoJS(
    //     "0x585532dee350b146d86490ba3b42333182308b3b", "ASZFGKJKLASDHGHJ");
    // print('encrypted--->$encrypted');
    // return;
    //

    final Map<String, dynamic> rawData = {
      "address": "0x585532dee350b146d86490ba3b42333182308b3b",
      "signature":
          "0x6d4784b7fe6a5423be86c061d53c357c4e52e4cfa3f34be685dc1d07f1d59a4667d37987994afab93c65dbe321b3df4b5696a3408e8bbea120fd8e702c8096491c"
    };

    final Map res = await NetworkCalls.applogin(rawData);

    if (res["success"]) {
      final UserController userController = Get.find();
      await userController.setUserData(res['data'] ?? {});

      if (userController.userData.value.countryId == -1 ||
          userController.userData.value.countryId == 0) {
        Routes.selectCountryScreen();
      }
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

      Routes.bottomBarScreen();
      resetVariable();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    termCondCheckBox.value = true;
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    termCondCheckBox.close();
  }
}
