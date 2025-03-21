import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import '../../../../networking/common_show_dialogs.dart';
import '../../../../networking/api_service.dart';
import '../../../../utilities/const_funtions.dart';

class OtpEnterForEmailVerifyController extends GetxController {
  RxBool isLoading = false.obs;
  RxString emailEnterByUser = "".obs;

  // ----------- 2. OTP Enter Page ------------
  RxBool isLoadingStack = false.obs;
  TextEditingController otpController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    emailEnterByUser.value = Get.arguments["emailEnter"] ?? "";
  }

  Future<void> verifyOtpBtnClick() async {
    if (otpController.text.trim().length != 4) {
      showdialogApiError("Please fill otp");
      return;
    }

    await removeFocusTwo();

    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "email": emailEnterByUser.value,
      "otp": otpController.text.trim(),
    };

    final Map res = await ApiService.verifyEmailAndOtp(rawData);

    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: res["msg"]);
      AppNotifier.showSuccessSnackBar(message: res["msg"]);
      // --------- do logout or update email and jwt token in local storage---

      Navigator.pop(Get.context!, true);

      // await CommonMethod.logoutApp(Get.context!, isLogoutDialogShow: false);

      // GlobalController globalController = Get.find();
      // bool isUserDataUpdated =
      //     await globalController.reLoginForUpdateUserData();
      // printDebugCustom('isUserDataUpdated-->$isUserDataUpdated');
      // if (isUserDataUpdated == true) {
      //   Get.back();
      // } else {
      //   // means email changed
      //   final UserController userController = Get.find();
      //   userController.userLogout("Please Login Again!");
      // }

      // ---------------------------------------------------------------------
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  // --------------- RESEND OTP ---------------------
  Future<void> reSendOtpBtnClick() async {
    await removeFocusTwo();

    isLoadingStack.value = true;

    final Map<String, dynamic> rawData = {
      "email": emailEnterByUser.value,
    };

    final Map res = await ApiService.sendEmailOtp(rawData);

    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: "OTP Resent");
      AppNotifier.showSuccessSnackBar(message: AppStrings.toastOTPResent);
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoadingStack.value = false;
  }
}
