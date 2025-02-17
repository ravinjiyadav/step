import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/const_funtions.dart';

class PhoneNoOtpEnterController extends GetxController {
  RxBool isLoading = false.obs;
  RxString phoneEnterByUser = "".obs;
  RxString countryCode = "".obs;

  // ----------- 2. OTP Enter Page ------------
  RxBool isLoadingStack = false.obs;
  TextEditingController otpController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
  }

  final EditProfileController editProfilecontroller =
      Get.put(EditProfileController());

  Future<void> verifyOtpBtnClick() async {
    if (otpController.text.trim().length != 6) {
      showdialogApiError("Please fill otp.");
      return;
    }

    await removeFocusTwo();

    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "phone": editProfilecontroller.phoneOTPDataModel.value.data![0].phone,
      "countryCode":
          editProfilecontroller.phoneOTPDataModel.value.data![0].countryCode,
      "orderId": editProfilecontroller.phoneOTPDataModel.value.data![0].orderId,
      "otp": otpController.text.trim(),
    };
    AppLogger.logD("RawData $rawData");

    final Map res = await NetworkCalls.verifyPhoneAndOtp(rawData);

    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: res["msg"]);
      AppNotifier.showSuccessSnackBar(message: res["msg"]);
      // --------- do logout or update email and jwt token in local storage---

      Navigator.pop(Get.context!, true);

      // ---------------------------------------------------------------------
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }
}
