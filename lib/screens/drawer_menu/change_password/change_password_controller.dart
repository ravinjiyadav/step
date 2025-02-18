// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/app_notifier.dart';
import '../../../../networking/network_calls.dart';
import '../../../../utilities/common_method.dart';
import '../../../../utilities/const_funtions.dart';
import '../../../networking/common_show_dialogs.dart';

class ChangePasswordController extends GetxController {
  RxBool isLoading = false.obs;
  GlobalKey<FormState> formKey = GlobalKey();

  TextEditingController passwordController = TextEditingController();
  TextEditingController cnfPasswordController = TextEditingController();
  RxBool obscureTextPass1 = true.obs;
  RxBool obscureTextPass2 = true.obs;

  Future<void> changePasswordBtnClick(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    await removeFocusTwo();

    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "password": passwordController.text.trim(),
      "confirm_password": cnfPasswordController.text.trim(),
    };

    final Map res = await NetworkCalls.changepassword(rawData);

    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      AppNotifier.showSuccessSnackBar(message:res["msg"] ?? "" );
      resetVariable();
      // Get.back();
      // Get.back();
      await userLogoutFromChangePassword(context);
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  Future<void> userLogoutFromChangePassword(BuildContext context) async {
    await CommonMethod.logoutApp(context, isLogoutDialogShow: false);
    // if (dashBoardScreenProviderGlobal.walkId != 0) {
    //   CommonMethod.showLoadingDialog(context, text: "Syncing...please wait.");
    //   dashBoardScreenProviderGlobal.sendDataAfter6HourApi(onFailure: (msg) {
    //     Navigator.pop(context);
    //     CommonMethod.showSuccessToast(msg: msg, isSuccess: false);
    //   }, onSuccess: (msg) {
    //     Navigator.pop(context);
    //     final UserController userController = Get.find();
    //     userController.userLogout("", isTostShow: false);
    //   });
    // } else {
    //   final UserController userController = Get.find();
    //   userController.userLogout("", isTostShow: false);
    // }
  }

  resetVariable() {
    isLoading.value = false;
    obscureTextPass1.value = true;
    obscureTextPass2.value = true;
    passwordController.clear();
    cnfPasswordController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    obscureTextPass1.close();
    obscureTextPass2.close();
    passwordController.dispose();
    cnfPasswordController.dispose();
  }
}
