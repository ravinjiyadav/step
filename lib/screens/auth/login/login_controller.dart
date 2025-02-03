import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/helper/database_helper.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/encrypt_hash.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

class LoginController extends GetxController {
  RxBool isLoading = false.obs;

  GlobalKey<FormState> formKey = GlobalKey();

  // TextEditingController emailController = TextEditingController(text: kDebugMode ? "amit.espsofttech@gmail.com" : "");
  // TextEditingController passwordController = TextEditingController(text: kDebugMode ? "Espsoft123#" : "");
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool obscureTextPass = true;

  String deviceName = "";
  String deviceId = "";

  @override
  void onInit() {
    super.onInit();
    print("Controller Initialized");
    getDeviceName();
  }

  getDeviceName() async {
    deviceName = await CommonMethod.getDeviceName();
     deviceId = await CommonMethod.getUniqueDeviceId();

    AppLogger.logD("Device Name is $deviceName");
    AppLogger.logD("Mobile id is  $deviceId");
  }

  Future<void> loginBtnClick() async {
    if (!formKey.currentState!.validate()) return;

    await removeFocusTwo();

    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "contact": emailController.text.trim(),
      "password": passwordController.text.trim(),
      "contactMethod": "email",
      "deviceName": deviceName,
      "deviceType": deviceTypeIsIos() ? "ios" : "android",
      "deviceId": deviceId,
      "appVersion":
          deviceTypeIsIos() ? DioAPI.iosAppVersion : DioAPI.androidAppVersion,
    };

    final Map res = await NetworkCalls.loginApi(rawData);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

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

      Routes.bottomBarScreen();
      resetVariable();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  RxBool isLoadingMeta = false.obs;

  Future<void> connectWalletAndroidBtnClick() async {
    //  ---- metamask ------

    isLoadingMeta.value = true;
    final CryptoController cryptoPaymentController = Get.find();
    String? metamaskAddress =
        await cryptoPaymentController.metamaskConnect(isLoadingMeta);

    if (metamaskAddress == null) {
      CommonMethod.showSuccessToast(msg: "Please Re-connect", isSuccess: false);
      isLoadingMeta.value = false;
      return;
    }

    String encryptedHash =
        encryptAESCryptoJS(metamaskAddress, DioAPI.encryptHashKey);

    isLoadingMeta.value = true;
    final Map<String, dynamic> rawData = {
      "hash": encryptedHash,
      "deviceName": deviceName,
      "deviceType": deviceTypeIsIos() ? "ios" : "android",
      "deviceId": deviceId,
      "appVersion":
          deviceTypeIsIos() ? DioAPI.iosAppVersion : DioAPI.androidAppVersion,
    };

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
        isLoadingMeta.value = false;
        return;
      }

      CommonMethod.showSuccessToast(msg: "Successfully logged in");

      Routes.bottomBarScreen();
      resetVariable();
    } else {
      // user not register

      showdialogApiError(res["msg"] ?? "");
    }

    AppLogger.logD("Step last");
    isLoadingMeta.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    isLoadingMeta.value = false;
    obscureTextPass = true;
    emailController.clear();
    passwordController.clear();
  }
}
