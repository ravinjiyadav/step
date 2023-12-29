// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:step_app/models/version_check_model.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/user_controller/user_controller.dart';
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
      // showdialogApiError("Please Check your Internet or Try again Letter!");
      showdialogApiError(res['msg'] ?? "");
    }

    isLoading.value = false;
  }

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
