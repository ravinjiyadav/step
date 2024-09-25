import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:step_app/routes/app_routes.dart';

class SignUpController extends GetxController {
  bool obscureTextPass = true;
  bool obscureTextConfirmPass = true;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  var qrCode = ''.obs; // Observable for the scanned QR code
  QRViewController? controller;

///////////////////////////////////Email Field Screen With OTP param

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController referralController = TextEditingController();

  @override
  void onClose() {
    controller?.dispose();
    super.onClose();
  }

  void onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) {
      qrCode.value = scanData.code ?? '';
      referralController.text = qrCode.value;
      if (qrCode.value.isNotEmpty) {
        Routes.signUpScreen();
      }
    });
  }
}
