import 'package:flutter/material.dart';
import 'package:get/get.dart';
//import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/signup/controller/sign_up_controller.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class QrCodeSignUp extends StatefulWidget {
  const QrCodeSignUp({super.key});

  @override
  State<QrCodeSignUp> createState() => _QrCodeSignUpState();
}

class _QrCodeSignUpState extends State<QrCodeSignUp> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  final SignUpController signupcontroller = Get.find();

  @override
  void dispose() {
  //  signupcontroller.controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignUpController>(
      key: UniqueKey(),
      builder: (_) => Scaffold(
        appBar: onlyBackBtnWithRouteappbar(
          "Scan QR code",
          () {
            Navigator.pop(context);
          },
          isBackBtnShow: true,
        ),
        body: Column(
          children: [
            // Expanded(
            //   flex: 2,
            //   child: QRView(
            //     key: qrKey,
            //     onQRViewCreated: signupcontroller.onQRViewCreated,
            //     overlay: QrScannerOverlayShape(
            //       borderColor: Colors.red,
            //       borderRadius: 10,
            //       borderLength: 30,
            //       borderWidth: 10,
            //       // cutOutSize: scanArea
            //     ),
            //   ),
            // ),
            // Expanded(
            //   flex: 1,
            //   child: Obx(() {
            //     return Center(
            //       child: Text(
            //         signupcontroller.qrCode.value.isEmpty
            //             ? 'Scan a QR code'
            //             : 'QR Code: ${signupcontroller.qrCode.value}',
            //         style: StyleUtility.ts14white400Soro,
            //       ),
            //     );
            //   }),
            // ),
          ],
        ),
      ),
    );
  }
}
