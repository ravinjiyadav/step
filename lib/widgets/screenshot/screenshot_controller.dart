// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';

class ScreenShotCaptureController extends GetxController {
  // screen shot
  ScreenshotController screenshotController = ScreenshotController();
  // Rx<Uint8List>? screenShotUint8List;
  Rx<File> screenShotFile = File('').obs;

  Future<void> screenShotCapture(RxBool isLoading) async {
    isLoading.value = true;
    screenShotFile.value = File('');

    await screenshotController
        .capture(delay: const Duration(milliseconds: 50))
        .then((Uint8List? image) async {
      if (image != null) {
        final directory = await getApplicationDocumentsDirectory();

        final File imageFile = await File(
                '${directory.path}/screenshot-${DateTime.now().microsecondsSinceEpoch}.png')
            .create();
        await imageFile.writeAsBytes(image);

        screenShotFile.value = imageFile;
        Future.delayed(const Duration(milliseconds: 50));
        isLoading.value = false;
        if (screenShotFile.value.path == "") {
          // CommonMethod.showSuccessToast(
          //     msg: "Please Try Again!", isSuccess: false);
          AppNotifier.showErrorSnackBar(message: AppStrings.toastPleaseTryAgain);
          isLoading.value = false;
          return;
        }

        int result = await showdialogScreenShot(screenShotFile);

        if (result == 0 || result == 2) {
          screenShotFile.value = File('');
          return;
        }

        // await imageFile.writeAsBytes(image);

        // Share Plugin
        await Share.shareFiles([imageFile.path]);
      }
    });
    isLoading.value = false;
  }
}

// ex
// 1) onTap: () {
//           screenshotController.screenShotCapture();
//         },

// 2) Obx(
//           () => Screenshot(
//             controller: screenshotController.screenshotController,
//             child: SingleChildScrollView(

// dialog

// show dialog screenshot
Future<int> showdialogScreenShot(Rx<File> screenShotFile) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        title: Text(
          "ScreenShot",
          style: StyleUtility.ts16white700SoroFBF8FF,
        ),
        content: Container(
          width: 250.h,
          height: 250.h,
          decoration: BoxDecoration(
              border: borderCustom(), borderRadius: borderRadiuscircular(8.r)),
          child: Obx(() => Image.file(screenShotFile.value)),
        ),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actions: <Widget>[
          Button(
            onPressed: () {
              Navigator.of(context).pop(1);
            },
            buttonName: AppStrings.buttonShare,
            btnHeight: 35.h,
            btnWidth: 103.w,
            // btnWidth: getWidth(0.28),
            // btnHeight: getHeight(0.045),
            btnfontsize: 11.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
          Button(
            onPressed: () {
              Navigator.of(context).pop(2);
            },
            buttonName: AppStrings.buttonDiscard,
            btnHeight: 35.h,
            btnWidth: 103.w,
            // btnWidth: getWidth(0.28),
            // btnHeight: getHeight(0.045),
            btnfontsize: 11.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
        ],
      );
    },
  );

  return showPopUp ?? 0;
}
