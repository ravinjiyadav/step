// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/version_check_model.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/dialogs/update_app_avaliable_dialog.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // newVersionCheck();

      newVersionCustomCheck();
    });
  }

  // ------------------- new version custom check -------
  RxBool isLoading = false.obs;
  // Rx<NewVersionModel> newVersionModelData = NewVersionModel().obs;
  Future<void> newVersionCustomCheck() async {
    isLoading.value = true;
    print('run1');
    final Map<String, dynamic> rawData = Platform.isAndroid
        ? {
            "id": DioAPI.appId,
            "android_version": DioAPI.androidAppVersion,
          }
        : {"id": DioAPI.appId, "ios_version": DioAPI.iosAppVersion};

    final Map res = await NetworkCalls.applicationstopflag(rawData);

    if (res["success"]) {
      final Map data = res["data"] ?? {};

      NewVersionModel newVersionModelData =
          NewVersionModel.fromMap(data, res['msg'] ?? "");
      if (newVersionModelData.approval) {
        _redirect(2000);
      } else {
        await showdialogUpdateAppAvilable(
            "Update App", newVersionModelData.msg, newVersionModelData.appLink);
      }
    } else {
      showdialogApiError("Server Error!");
    }

    isLoading.value = false;
  }
  // RxBool isLoading = false.obs;
  // Rx<NewVersionModel> newVersionModelData = NewVersionModel().obs;
  // Future<void> newVersionCustomCheck() async {
  //   isLoading.value = true;

  //   final Map res = await NetworkCalls.stopapplicationflag(DioAPI.appId);

  //   if (res["success"]) {
  //     final Map data = res["data"] ?? {};

  //     newVersionModelData.value =
  //         NewVersionModel.fromMap(data, res['msg'] ?? "");

  //     if (Platform.isAndroid) {
  //       if (newVersionModelData.value.androidVersion ==
  //           DioAPI.androidAppVersion) {
  //         _redirect(2000);
  //         return;
  //       } else {
  //         await showdialogUpdateAppAvilable(
  //             "Update App",
  //             newVersionModelData.value.msg,
  //             newVersionModelData.value.androidAppLink);
  //       }
  //     } else {
  //       if (newVersionModelData.value.iosVersion == DioAPI.iosAppVersion) {
  //         _redirect(2000);
  //         return;
  //       } else {
  //         await showdialogUpdateAppAvilable(
  //             "Update App",
  //             newVersionModelData.value.msg,
  //             newVersionModelData.value.iosAppLink);
  //       }
  //     }
  //   } else {
  //     showdialogApiError("Server Error!");
  //   }

  //   isLoading.value = false;
  // }

  // ----------------------------------------

  Future<void> _redirect(timemillisecond) async {
    // timer = Timer(
    Timer(
      Duration(milliseconds: timemillisecond),
      () async {
        await SystemChrome.setEnabledSystemUIMode(
          SystemUiMode.manual,
          overlays: [
            SystemUiOverlay.top,
            SystemUiOverlay.bottom,
          ],
        );

        final UserController userController = Get.find();

        await userController.alreadyLoginCheck();
      },
    );
  }

  @override
  void onClose() {
    super.onClose();
    // timer?.cancel();
  }
}

// confimation dialog
Future<bool> showdialogCloseApplication(
    String title, String text, String link) async {
  final showPopUp = await showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (BuildContext context) {
      return WillPopScope(
          onWillPop: () {
            return Future(() => false);
          },
          child: AlertDialog(
            backgroundColor: ColorUtility.bgColor.withOpacity(0.1),
            titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
            contentPadding: EdgeInsets.all(16.h),
            shape:
                RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
            title: Text(
              title,
              style: StyleUtility.ts16white700SoroFBF8FF,
            ),
            content: SizedBox(
              width: double.infinity,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(text,
                        textAlign: TextAlign.center,
                        style: StyleUtility.ts14white400Soro),
                  ),
                ],
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: <Widget>[
              Button(
                onPressed: () async {
                  // Navigator.of(context).pop(true);
                  await launchUrlBrowser(link);
                },
                buttonName: 'Confirm',
                btnWidth: getWidth(0.15),
                btnHeight: getHeight(0.045),
                btnfontsize: 12.sp,
                borderRadius: borderRadiuscircular(3.r),
              ),
              sizedboxWidth(10),
              Button(
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
                buttonName: 'No',
                btnWidth: getWidth(0.15),
                btnHeight: getHeight(0.045),
                btnfontsize: 12.sp,
                borderRadius: borderRadiuscircular(3.r),
              ),
            ],
          ));
    },
  );

  return showPopUp ?? false;
}
