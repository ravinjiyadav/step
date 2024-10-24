import 'package:get/get.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/encrypt_hash.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import '../../../networking/common_show_dialogs.dart';

class DrawerMenuController extends GetxController {
  RxBool isLoading = false.obs;

  final String _appStoreId = '6473780792';

  final InAppReview _inAppReview = InAppReview.instance;

  Future<void> deleteAccountApi() async {
    bool result = await showdialogDeleteAccount();
    if (result == false) return;

    bool result2 = await showdialogDeleteAccount2(
        "Alert",
        "Please note\n that your data will be permanently deleted and will not be recoverable in the future.",
        // "Your data will not be recoverable in future.",
        DialogType.deleteAcountConf);
    if (result2 == false) return;

    isLoading.value = true;

// web view
    final UserController userController = Get.find();
    String deleteUrl =
        '${DioAPI.deleteUserBaseUrl}{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authToken":"${userController.userData.value.jwtToken}"}';
    isLoading.value = false;
    await launchUrlBrowser(deleteUrl);
// -------------

    // final Map res = await NetworkCalls.deleteuser();

    // if (res["success"]) {
    //   CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
    //   final UserController userController = Get.find();
    //   userController.userLogout("", isTostShow: false);
    // } else {
    //   showdialogApiError(res["msg"]);
    // }
    isLoading.value = false;
  }

  Future<void> openStoreListing() =>
      _inAppReview.openStoreListing(appStoreId: _appStoreId);

  RxBool isLoadingMeta = false.obs;


  Future<void> connectWalletBtnClick() async {
    //  ---- metamask ------


   // CommonMethod.showLoadingDialog(Get.context!);
    isLoadingMeta.value = true;
    final CryptoController cryptoPaymentController = Get.find();
    String? metamaskAddress =
    await cryptoPaymentController.metamaskConnect(isLoadingMeta);

    if (metamaskAddress == null) {
      CommonMethod.showSuccessToast(msg: "Please Re-connect", isSuccess: false);
      isLoadingMeta.value = false;
    //  Get.back();
      return;
    }

    String encryptedHash =
    encryptAESCryptoJS(metamaskAddress, DioAPI.encryptHashKey);

    isLoadingMeta.value = true;
     CommonMethod.showLoadingDialog(Get.context!);
    final Map<String, dynamic> rawData = {"hash": encryptedHash};

    AppLogger.logD("Wallet address is ${metamaskAddress}");
    AppLogger.logD("Wallet address encryptedHash ${encryptedHash}");

    ///TODO api code add update
    // final Map res = await NetworkCalls.applogin(rawData);
    //
    // if (res["success"]) {
    //   final UserController userController = Get.find();
    //   await userController.setUserData(res['data'] ?? {});
    //
    //   var records = res["data"]["logs"];
    //   DatabaseHelper databaseHelper = DatabaseHelper();
    //
    //   await databaseHelper.insertAllRecordsOnLogin(records);
    //
    //   if (userController.userData.value.countryId == -1 ||
    //       userController.userData.value.countryId == 0) {
    //     Routes.selectCountryScreen();
    //     isLoadingMeta.value = false;
    //     return;
    //   }
    //
    //   CommonMethod.showSuccessToast(msg: "Successfully logged in");
    //
    //   Routes.bottomBarScreen();
    //   resetVariable();
    // } else {
    //   // user not register
    //
    //   showdialogApiError(res["msg"] ?? "");
    // }

    AppLogger.logD("Step last");
    isLoadingMeta.value = false;
  }


}
