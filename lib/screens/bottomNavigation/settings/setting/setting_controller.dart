import 'package:get/get.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

class SettingController extends GetxController {
  RxBool isLoading = false.obs;

  Future<void> deleteAccountApi() async {
    bool result = await showdialogDeleteAccount();
    if (result == false) return;

    bool result2 = await showdialogDeleteAccount2(
        "Alert", "your data will not Recover in future?");
    if (result2 == false) return;

    isLoading.value = true;

// web view
    final UserController userController = Get.find();
    String deleteUrl =
        '${DioAPI.deleteUserBaseUrl}{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authtoken":"${userController.userData.value.jwtToken}"}';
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
}
