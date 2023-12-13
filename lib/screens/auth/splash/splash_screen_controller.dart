// ignore_for_file: avoid_print

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:new_version_plus/new_version_plus.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';

class SplashScreenController extends GetxController {
  final newVersion = NewVersionPlus(
      iOSId: DioAPI.iosBundleId,
      androidId: DioAPI.androidBundleId,
      // androidId: "com.espsofttech.stepmint",
      // androidId: "com.centurycoin.cryptox",
      androidPlayStoreCountry: "en_Gb");

  Timer? timer;

  @override
  void onInit() {
    super.onInit();
    advancedStatusCheck(newVersion);
    stopApplicationInPremiumFutureAPP();
    // _redirect(3000);
  }

  // -------------

  advancedStatusCheck(NewVersionPlus newVersion) async {
    try {
      final status = await newVersion.getVersionStatus();
      // print('status---status--->${status?.storeVersion}');
      if (status != null) {
        if (status.canUpdate == true) {
          // if (status.localVersion != status.storeVersion) {
          newVersion.showUpdateDialog(
            context: Get.context!,
            versionStatus: status,
            dialogTitle: 'Update Available',
            dialogText:
                'Please update the app from ${status.localVersion} to ${status.storeVersion}',
            launchModeVersion: LaunchModeVersion.external,
            dismissAction: () {
              Get.back();
            },
          );
        }
      }
    } catch (e) {
      print('status---status catch--->$e');
    }
  }

  //---------------

  Future<void> _redirect(timemillisecond) async {
    timer = Timer(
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

  RxBool isLoading = false.obs;
  Future<void> stopApplicationInPremiumFutureAPP() async {
    if (DioAPI.androidBundleId != "com.primium.stepmint") {
      _redirect(3000);

      return;
    }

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
    timer?.cancel();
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
