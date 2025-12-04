import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/signup/model/signup_email_model.dart';
import 'package:step_app/screens/auth/signup/model/signup_email_otp_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/const_funtions.dart';

import '../../../../../../networking/repository/withdraw_wallet_repository.dart';
import '../send_coin_controller.dart';

class CreditVerifyOtpController extends GetxController {
  Timer? timer;
  int secondsRemainingEmail = 60;
  bool enableResendEmail = false;

  RxBool isVerifyOtpLoading = false.obs;



  TextEditingController emailOTPController = TextEditingController();

  void resendCodeEmail() {
    secondsRemainingEmail = 60;
    enableResendEmail = false;
    update();
    resendEmailOTP();
  }

  @override
  dispose() {
    timer!.cancel();
    super.dispose();
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }

/////////////////////////Email

  Rx<SignupEmailModel> emailDataModel = SignupEmailModel().obs;


/////////////////////////Email OTP
  final SendCoinController controller = Get.find();


  Future<void> verifyOtpTransferApi() async {



    isVerifyOtpLoading.value = true;
    int type = controller.sendType == SendType.nftBox
        ? 5
        : controller.sendType == SendType.business
        ? 6
        : 7;

    final Map<String, dynamic> payload = {
      "transfer_amount": controller.amountController.text,
      "receiver_address": controller.addressController.text.trim(),
      "walletType": type,
      "otp": emailOTPController.text
    };

    final Map response = await WithdrawWalletRepository.verifyCreditTransfer(
      payload,
    );

    if (response["success"]) {
      // controller.resetVariable();
      // await controller.getTransferCreditInfo();
      //
      // final WalletController walletController = Get.find();
      // walletController.refreshPage();

      Get.back(result: true);

      AppNotifier.showSuccessSnackBar(message: response["msg"] ?? "");

    } else {
      showdialogApiError(response["msg"]);
    }
    isVerifyOtpLoading.value = false;
  }





/////////////////////////Resend OTP

  Future<void> resendEmailOTP() async {

    final Map<String, dynamic> payload = {
      "receiver_address": controller.addressController.text.trim(),
    };

    final Map response = await WithdrawWalletRepository.sendCreditTransferEmailOtp(
      payload,
    );

    if (response["success"]) {

      AppNotifier.showSuccessSnackBar(message: response["msg"] ?? "");


    } else {
      showdialogApiError(response["msg"]);
    }
  }



}
