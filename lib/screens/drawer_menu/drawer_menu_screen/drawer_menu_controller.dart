import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/drawer_menu_screen/check_free_user_model.dart';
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

  // Future<void> helpSupportClick() async {
  //   await removeFocusTwo();
  //
  //   CommonMethod.showLoadingDialog(Get.context!);
  //   final Map res = await NetworkCalls.checkFreeUser();
  //
  //   CheckFreeSignUpModel
  //   if (res["success"]) {
  //     CommonMethod.showSuccessToast(msg: res["msg"]);
  //
  //     if (res["data"]["free_signup"] == true) {
  //
  //     } else {
  //
  //     }
  //     //  Routes.ticketRaiseScreen();
  //   } else {
  //     await showdialogApiError(res["msg"]);
  //   }
  //   Get.back();
  // }

  CheckFreeSignUpModel? checkFreeSignUpModel;

  helpSupportClick() async {
    CommonMethod.showLoadingDialog(Get.context!);

    await NetworkCalls.checkFreeUser().then((value) async {
      Get.back();
      if (value.success == true) {
        checkFreeSignUpModel = value;

        if (checkFreeSignUpModel?.data?.freeSignup == true) {
          await showdialogApiError(value.msg ?? "");
        } else {
          Routes.ticketRaiseScreen();
        }
      } else {
        await showdialogApiError(value.msg ?? "");
      }
    }).onError((error, stackTrace) async {
      await showdialogApiError(error.toString() ?? "");
      Get.back();
    });
  }
}
