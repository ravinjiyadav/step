import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/helper/database_helper.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/encrypt_hash.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/shared_preference.dart';

class LoginController extends GetxController {
  RxBool isLoading = false.obs;

  GlobalKey<FormState> formKey = GlobalKey();


  TextEditingController emailController = TextEditingController(
    text: kDebugMode ? "mahima@espsofttech.org" : "",
  );
  TextEditingController passwordController = TextEditingController(
    text: kDebugMode ? "Mahima123#" : "",
  );
  bool obscureTextPass = true;

  String deviceName = "";
  String deviceId = "";

  final CryptoController cryptoController = Get.find();

  @override
  void onInit() {
    super.onInit();
    getDeviceName();

    cryptoController.initAppKit(Get.context!);
  }

  showHealthApi() async {
    final Map res = await ApiService.showHealthFormApi();
    if (res["success"]) {
      final bool showHealthForm = res["data"] ?? false;
      Preference.setHealthScreenShow(showHealthForm);
      AppLogger.logD("Show Health Form: $showHealthForm");
      // if (showHealthForm) {
      //   Routes.healthProfileScreen();
      // }
    }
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
      "appVersion": deviceTypeIsIos()
          ? ApiEndPoint.iosAppVersion
          : ApiEndPoint.androidAppVersion,
    };

    final Map res = await ApiService.loginApi(rawData);

    if (res["success"]) {
      var records = res["data"]["logs"];
      DatabaseHelper databaseHelper = DatabaseHelper();

      await databaseHelper.insertAllRecordsOnLogin(records);

      calculateTotalSteps(res["data"]["logs"]);

      final UserController userController = Get.find();
      await userController.setUserData(res['data'] ?? {});

      Preference.setShowWarning(res['data']["showAlert"] ?? false);

      Preference.setFName(res['data']["name"] ?? "");
      Preference.setFirstTimeLogin(true);

      showHealthApi();
      if (userController.userData.value.countryId == -1 ||
          userController.userData.value.countryId == 0) {
        Routes.selectCountryScreen();
        isLoading.value = false;
        return;
      }

      if ((res['data']["showAlert"] ?? false) == true) //showAlert
      {
        AppLogger.logD("Show Alert is true");
        Routes.warningMessageScreen();
        return;
      } else if ((res['data']["showAlert"] == false) &&
          Preference.getHealthScreenShow() &&
          Preference.getFirstTimeLogin()) {
        AppLogger.logD("Show Alert is false and Health Screen is true");

        Routes.healthProfileScreen();
        return;
      }

      Routes.bottomBarScreen();

      // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      resetVariable();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  int calculateTotalSteps(List logs) {
    if (logs.isEmpty) {
      return 0; // Return 0 if logs are empty
    }

    int totalSteps = 0;
    try {
      for (var log in logs) {
        //  totalSteps += (log["steps"] as int); // Cast steps to int
        totalSteps +=
            (int.tryParse(log["steps"].toString()) ?? 0); // Cast steps to int
      }

      if (totalSteps >= 10000) {
        Preference.set10KStepSync(true);
      }

      AppLogger.logD("Total step on login $totalSteps");

      return totalSteps;
    } catch (e) {
      AppLogger.logD("Total step on login $totalSteps");
      return totalSteps;
    }
    // Iterate through the logs and sum the steps
  }

  bool connectInProgress = false;

  bool isCancelled = false;

  Future<void> connectWallet() async {
    cryptoController.connectedWalletAddress = "";

    // Initialize and open the modal to connect wallet
    cryptoController.connectWalletOrDisconnectWallet();

    if (connectInProgress) {
      AppLogger.logD("Connect already in progress, skipping...");
      return;
    }

    connectInProgress = true;

    // Wait for the user to connect wallet
    await Future.doWhile(() async {
      if (isCancelled) {
        AppLogger.logD("Wallet connect loop cancelled");
        return false;
      }
      await Future.delayed(const Duration(milliseconds: 500));
      return cryptoController.connectedWalletAddress.isEmpty;
    });

    // Wallet connected — get address
    String address = cryptoController.connectedWalletAddress;

    if (address == "") {
      return;
    }
    AppLogger.logD("Address to login: $address");

    AppLogger.logD("Update api call");

    connectWalletAndroidBtnClick(address);

    connectInProgress = false;
  }

  //
  // Future<void> connectWallet() async {
  //
  //   cryptoController.connectedWalletAddress = "";
  //   // Initialize and open the modal to connect wallet
  //   cryptoController.connectWalletOrDisconnectWallet();
  //
  //   // Wait for the user to connect wallet
  //   await Future.doWhile(() async {
  //     AppLogger.logD("For loop call");
  //
  //     await Future.delayed(const Duration(milliseconds: 500));
  //     return cryptoController.connectedWalletAddress.isEmpty;
  //   });
  //
  //   // Wallet connected — get address
  //   final address = cryptoController.connectedWalletAddress;
  //   AppLogger.logD("Address to login: $address");
  //
  //
  //   AppLogger.logD("Login api call");
  //
  //   connectWalletAndroidBtnClick(address);
  // }

  RxBool isLoadingMeta = false.obs;

  Future<void> connectWalletAndroidBtnClick(String metamaskAddress) async {
    //  ---- metamask ------

    isLoadingMeta.value = true;

    // final CryptoController cryptoPaymentController = Get.find();
    // String? metamaskAddress =
    //     await cryptoPaymentController.metamaskConnect(isLoadingMeta);
    //
    // if (metamaskAddress == null) {
    //   // CommonMethod.showSuccessToast(msg: "Please Re-connect", isSuccess: false);
    //   AppNotifier.showErrorSnackBar(message: AppStrings.toastPleaseReconnect);
    //   isLoadingMeta.value = false;
    //   return;
    // }


    String encryptedHash = encryptAESCryptoJS(
      metamaskAddress,
      ApiEndPoint.encryptHashKey,
    );

    isLoadingMeta.value = true;
    final Map<String, dynamic> rawData = {
      "hash": encryptedHash,
      "deviceName": deviceName,
      "deviceType": deviceTypeIsIos() ? "ios" : "android",
      "deviceId": deviceId,
      "appVersion": deviceTypeIsIos()
          ? ApiEndPoint.iosAppVersion
          : ApiEndPoint.androidAppVersion,
    };

    final Map res = await ApiService.applogin(rawData);

    if (res["success"]) {
      var records = res["data"]["logs"];
      DatabaseHelper databaseHelper = DatabaseHelper();

      await databaseHelper.insertAllRecordsOnLogin(records);

      calculateTotalSteps(res["data"]["logs"]);

      final UserController userController = Get.find();
      await userController.setUserData(res['data'] ?? {});

      Preference.setShowWarning(res['data']["showAlert"] ?? false);
      Preference.setFName(res['data']["name"] ?? "");

      if (userController.userData.value.countryId == -1 ||
          userController.userData.value.countryId == 0) {
        Routes.selectCountryScreen();
        isLoadingMeta.value = false;
        return;
      }

      if ((res['data']["showAlert"] ?? false) == true) //showAlert
      {
        Routes.warningMessageScreen();
        return;
      }

      // CommonMethod.showSuccessToast(msg: "Successfully logged in");
      AppNotifier.showSuccessSnackBar(
        message: AppStrings.toastSuccessfullyLoggedIn,
      );

      Routes.bottomBarScreen();
      resetVariable();
    } else {
      // user not register

      showdialogApiError(res["msg"] ?? "");
    }

    AppLogger.logD("Step last");
    isLoadingMeta.value = false;
  }

  @override
  void onClose() {
    isCancelled = true;

    AppLogger.logD("on close call");
    super.onClose();
  }

  resetVariable() {
    isLoading.value = false;
    isLoadingMeta.value = false;

    obscureTextPass = true;
    emailController.clear();
    passwordController.clear();
  }
}
