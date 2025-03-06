// ignore_for_file: avoid_print

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:step_app/models/version_check_model.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/widgets/dialogs/update_app_avaliable_dialog.dart';
import '../../../networking/common_show_dialogs.dart';
import '../../../utilities/const_funtions.dart';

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

  Future<void> newVersionCustomCheck() async {
    isLoading.value = true;

    final Map<String, dynamic> rawData = deviceTypeIsIos()
        ? {"id": ApiEndPoint.appId, "ios_version": ApiEndPoint.iosAppVersion}
        : {
            "id": ApiEndPoint.appId,
            "android_version": ApiEndPoint.androidAppVersion,
          };

    final Map res = await ApiService.applicationstopflag(rawData);

    if (res["success"]) {
      final Map data = res["data"] ?? {};

      NewVersionModel newVersionModelData =
          NewVersionModel.fromMap(data, res['msg'] ?? "");

      //   if (newVersionModelData.showMaintenancePopup && newVersionModelData.isAppInMaintenance ) {
      //     showDialogMaintenance(newVersionModelData.maintenanceMsg, () {
      //     });
      //   }else if(newVersionModelData.showMaintenancePopup){
      //     showDialogMaintenance(newVersionModelData.maintenanceMsg, () {
      //       _redirect(2000);
      //     });
      //   }
      //   else if (newVersionModelData.approval) {
      //     _redirect(2000);
      //   }
      //   else {
      //     await showdialogUpdateAppAvilable(
      //         "Update App", newVersionModelData.msg, newVersionModelData.appLink);
      //   }
      // } else {
      //   showdialogApiError(res['msg'] ?? "");
      // }

      if (!newVersionModelData.approval) {
        await showdialogUpdateAppAvilable(
            "Update App", newVersionModelData.msg, newVersionModelData.appLink);
      } else if (newVersionModelData.showMaintenancePopup &&
          newVersionModelData.isAppInMaintenance) {
        showDialogMaintenance(newVersionModelData.maintenanceTitle,
            newVersionModelData.maintenanceMsg, () {});
      } else if (newVersionModelData.showMaintenancePopup) {
        showDialogMaintenance(newVersionModelData.maintenanceTitle,
            newVersionModelData.maintenanceMsg, () {
          _redirect(2000);
        });
      } else {
        _redirect(2000);
      }
    } else {
      showdialogApiError(res['msg'] ?? "");
    }

    isLoading.value = false;
  }

  // ----------------------------------------

  Future<void> _redirect(timemillisecond) async {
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
}
