import 'package:flutter/material.dart';
import 'package:get/get.dart';
//import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/auth/signup/controller/signup_email_controller.dart';
import 'package:step_app/screens/auth/signup/controller/signup_mobile_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

class SignUpController extends GetxController {
  bool obscureTextPass = true;
  bool obscureTextConfirmPass = true;
  bool isLoading = false;
  RxBool termCondCheckBox = false.obs;

  var qrCode = ''.obs; // Observable for the scanned QR code
 // QRViewController? controller;

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController referralController = TextEditingController();

  @override
  void onClose() {
  //  controller?.dispose();
    super.onClose();
  }

  // void onQRViewCreated(QRViewController controller) {
  //   this.controller = controller;
  //   controller.scannedDataStream.listen((scanData) {
  //     qrCode.value = scanData.code ?? '';
  //     referralController.text = qrCode.value;
  //     if (qrCode.value.isNotEmpty) {
  //       Routes.signUpScreen();
  //     }
  //   });
  // }

  final SignupMobileController mobileController = Get.find();
  final SignupEmailController emailController = Get.find();

//////////////////Signup Api
  Future<void> signupBtnClick() async {
    bool isMobileSkip = Get.arguments?["isMobileSkip"] ?? false;

    AppLogger.logD("isMobileSkip $isMobileSkip");

    isLoading = true;
    update();
    await removeFocusTwo();

    final Map<String, dynamic> rawData = {
      "token": isMobileSkip == false
          ? mobileController.mobileOTPDataModel.value.data![0].token
          : emailController.emailOTPDataModel.value.data![0].token,
      "isMobileSkip": isMobileSkip,
      "firstName": firstNameController.text.trim(),
      "lastName": lastNameController.text.trim(),
      "referralAddress": referralController.text.trim(),
      "password": passwordController.text.trim(),
      "confirmPassword": confirmPasswordController.text.trim(),
    };

    printDebugCustom('signup raw data==>$rawData');
    final Map res = await NetworkCalls.signupApi(rawData);

    if (res["success"] == true) {
      // emailDataModel.value = SignupEmailModel.fromJson(res);
      update();
      //  CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

      //   if (res["is_popup_show"] ?? false == true) {
      if (res["is_popup_show"] ?? false == true) {
        showDialogForFreeSignup(res["title"] ?? "", res["description"] ?? "");
      } else {
        // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
        AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");
        Get.offAllNamed(RouteName.loginScreen);
      }

      // Routes.loginScreen();
    } else {
      showdialogApiError(res["msg"]);
      update();
    }
    isLoading = false;
  }
}
