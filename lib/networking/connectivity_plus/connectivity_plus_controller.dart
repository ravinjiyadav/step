// ignore_for_file: avoid_print, unrelated_type_equality_checks
import 'dart:io';
import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';

class ConnectivityPlusController extends GetxController {
  // internet check with snakbar
  bool alertDiloagInternetOpen = false;
  Future<bool> checkInternetConnection() async {
    bool isWifiMobDataOn = await isWifiMobileDataOn();

    if (isWifiMobDataOn == false) {
     // showSnakBarBottomCustomRed('Please turn on your wifi or mobile data');
      // CommonMethod.showErrorMsg(msg: "Please turn on your wifi or mobile data");
     AppNotifier.showErrorSnackBar(message:AppStrings.toastPleaseTurnOnYourWifiOrMobileData);
      return false;
    }

    bool isInterNetRuning = await hasNetwork();

    if (isInterNetRuning == false) {
     // showSnakBarBottomCustomRed('No Internet found.');
      // CommonMethod.showErrorMsg(msg: "No Internet found.");
      AppNotifier.showErrorSnackBar(message: "No Internet found.");
      return false;
    }

    return true;
  }

  // RxBool snakBarOpen = false.obs;
  // check internet connection and open the dialog
  // Future<bool> checkInternetConnection1() async {
  //   bool isWifiMobDataOn = await isWifiMobileDataOn();

  //   if (isWifiMobDataOn == true) {
  //     // wifi mob data on hai
  //     bool isOnline = await hasNetwork(); // internet chal rha h kya

  //     if (isOnline == true) {
  //       // internet pack hai
  //     } else {
  //       // internet pack nahi h
  //     }
  //     printDebugCustom('isOnline--->$isOnline');

  //     return true;
  //   } else {
  //     // wifi , mobile data off h

  //     printDebugCustom('abcd wifi mob data off, dialog response before');

  //     bool res = await noInternetErrorDialog();

  //     printDebugCustom('abcd wifi mob data off, dialog response--->$res');
  //     if (res) {
  //       return true;
  //     }

  //     return true;
  //   }
  // }

  Future<bool> isWifiMobileDataOn() async {
    final connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      return false;
    }
    return true;
  }

  Future<bool> hasNetwork() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      // printDebugCustom('result hasNetwork--->$result');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  // dialog try again btn click

  // Future<bool?> dialogTryAgainBtnClick() async {
  //   bool isWifiMobDataOn = await isWifiMobileDataOn();
  //   if (isWifiMobDataOn == false) {
  //     showSnakBarBottomCustomRed('Please turn on your wifi or mobile data');

  //     return null;
  //   }

  //   bool isInterNetRuning = await hasNetwork();
  //   if (isInterNetRuning == false) {
  //     showSnakBarBottomCustomRed('No Internet found.');

  //     return null;
  //   }
  //   return true;
  // }
  // // dialog try again btn click
  // Future<void> dialogTryAgainBtnClick() async {
  //   Navigator.of(Get.context!).pop(true);
  //   bool res = await checkInternetConnection();

  //   final connectivityResult = await Connectivity().checkConnectivity();
  //   if (connectivityResult == ConnectivityResult.none) {
  //     noInternetErrorDialog();
  //     ScaffoldMessenger.of(Get.context!).showSnackBar(SnackBar(
  //         backgroundColor: Colors.red,
  //         content: Text(
  //           'Please turn on your wifi or mobile data',
  //           style: StyleUtility.ts14white400Soro.copyWith(color: Colors.white),
  //         )));
  //   } else {
  //     Navigator.of(Get.context!).pop(true);
  //   }

  //   printDebugCustom('res connectivity dialog result --->$res');
  // }
}
