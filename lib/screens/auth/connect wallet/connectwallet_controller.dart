import 'package:get/get.dart';
import 'package:step_app/networking/dio_api.dart';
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
      return;
    }

    //
    // connect wallet code----- production ----------
    isLoading.value = true;
    final CryptoController cryptoPaymentController = Get.find();

    String? metamaskAddress =
        await cryptoPaymentController.metamaskConnect(isLoading);

    if (metamaskAddress == null) {
      CommonMethod.showSuccessToast(msg: "Please Re-connect", isSuccess: false);
      isLoading.value = false;
      return;
    }

    String encryptedHash =
        encryptAESCryptoJS(metamaskAddress, DioAPI.encryptHashKey);
    isLoading.value = true;
    final Map<String, dynamic> rawData = {"hash": encryptedHash};

    final Map res = await NetworkCalls.applogin(rawData);

    if (res["success"]) {
      final UserController userController = Get.find();
      await userController.setUserData(res['data'] ?? {});

      if (userController.userData.value.countryId == -1 ||
          userController.userData.value.countryId == 0) {
        Routes.selectCountryScreen();
        isLoading.value = false;
        return;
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
