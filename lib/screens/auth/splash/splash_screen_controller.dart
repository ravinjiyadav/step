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
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/dialogs/update_app_avaliable_dialog.dart';

class SplashScreenController extends GetxController {
  // Timer? timer;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // newVersionCheck();
      // stopApplicationInPremiumFutureAPP();
      newVersionCustomCheck();
    });
  }

  // ------------------- new version custom check -------
  RxBool isLoading = false.obs;
  Rx<NewVersionModel> newVersionModelData = NewVersionModel().obs;
  Future<void> newVersionCustomCheck() async {
    isLoading.value = true;

    // final Map res = await NetworkCalls.newVersionCheck(DioAPI.appId);
    final Map res = {
      "success": true,
      "msg": "This app is depricated, New version avialable Please download!",
      "data": {
        "android_version": 1,
        "ios_version": 1,
        "android_app_link": "httttp",
        "ios_app_link": "httttp"
      }
    };

    if (res["success"]) {
      print('run3');
      final Map data = res["data"] ?? {};

      newVersionModelData.value = NewVersionModel.fromMap(data, res['msg']);

      if (Platform.isAndroid) {
        if (newVersionModelData.value.androidVersion ==
            DioAPI.androidAppVersion) {
          _redirect(3000);
          return;
        } else {
          print('run11111');
          await showdialogUpdateAppAvilable(
              "Update App",
              newVersionModelData.value.msg,
              newVersionModelData.value.androidAppLink);
        }
        // if (DioAPI.appId == 1) {
        //   // mr mint

        // } else if (DioAPI.appId == 2) {
        //   // premium future
        // } else if (DioAPI.appId == 3) {
        //   // shubham
        // }
      } else {}
    } else {
      print('run4');
      _redirect(3000);
    }

    isLoading.value = false;
    print('run5');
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

  // ----- check stop api -----

  Future<void> stopApplicationInPremiumFutureAPP() async {
    showdialogUpdateAppAvilable("Update App", "abc", '2');
    return;
    if (DioAPI.androidBundleId != "com.primium.stepmint") {
      _redirect(3000);

      return;
    }
    print('run1');
    isLoading.value = true;

    final Map res = await NetworkCalls.stopapplicationflag();

    // List<CountryModel> countryList = <CountryModel>[];

    if (res["success"]) {
      // final List data = res["data"] ?? [];

      await showdialogCloseApplication(
          "Alert", res['msg'] ?? "", res['data']['link'] ?? "");
    } else {
      _redirect(3000);
    }

    isLoading.value = false;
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
