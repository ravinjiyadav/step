import 'package:get/get.dart';
import 'package:step_app/helper/database_helper.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/encrypt_hash.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';

import '../../../../networking/common_show_dialogs.dart';

class LoginAndroidController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool termCondCheckBox = true.obs;

  // 1. For ios user -- login btn

  Future<void> loginIosBtnClick() async {
    bool isDisable = await checkTerCondition();
    if (isDisable) {
      return;
    }
    Routes.loginIosScreen();
  }

  // 2. For android user -- connect wallet btn ------
  Future<void> connectWalletAndroidBtnClick() async {
    bool isDisable = await checkTerCondition();
    if (isDisable) {
      return;
    }

    //  ---- metamask ------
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

      var records = res["data"]["logs"];
      DatabaseHelper databaseHelper = DatabaseHelper();

      await databaseHelper.insertAllRecordsOnLogin(records);

      if (userController.userData.value.countryId == -1 ||
          userController.userData.value.countryId == 0) {
        Routes.selectCountryScreen();
        isLoading.value = false;
        return;
      }

      CommonMethod.showSuccessToast(msg: "Successfully logged in");

      Routes.bottomBarScreen();
      resetVariable();
    } else {
      // user not register

      if ((res["status"] ?? 1) == 401) {
        Routes.signUpAndroidScreen(metamaskAddress);
      } else {
        showdialogApiError(res["msg"] ?? "");
      }
    }
    isLoading.value = false;
  }

  Future<bool> checkTerCondition() async {
    if (termCondCheckBox.value == false) {
      CommonMethod.showSuccessToast(
          msg: "Please check the Terms and Conditions and Privacy Policy.",
          isSuccess: false);
      return true;
    }
    return false;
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
