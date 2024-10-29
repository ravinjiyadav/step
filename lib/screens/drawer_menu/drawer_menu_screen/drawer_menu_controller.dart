import 'package:get/get.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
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
    //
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
}
