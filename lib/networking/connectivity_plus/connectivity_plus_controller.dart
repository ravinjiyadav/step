import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:step_app/networking/connectivity_plus/no_internet_dialog.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

class ConnectivityPlusController extends GetxController {
  Future<bool> checkInternetConnection({bool dialogAction = false}) async {
    bool isConnectedInternet =
        await isConnectedInertNet(); // wifi mobile data on h

    if (isConnectedInternet == true) {
      // wifi mob data on hai
      bool isOnline = await hasNetwork(); // internet chal rha h kya

      if (isOnline == true) {
        // internet pack hai
      } else {
        // internet pack nahi h
      }
      printDebugCustom('isOnline--->$isOnline');

      return true;
    } else {
      // wifi , mobile data off h
      if (dialogAction) {
        final connectivityResult = await Connectivity().checkConnectivity();
        if (connectivityResult == ConnectivityResult.none) {
          noInternetErrorDialog();
          ScaffoldMessenger.of(Get.context!).showSnackBar(SnackBar(
              backgroundColor: Colors.red,
              content: Text(
                'Please turn on your wifi or mobile data',
                style:
                    StyleUtility.ts14white400Soro.copyWith(color: Colors.white),
              )));
        } else {
          Navigator.of(Get.context!).pop(true);
        }
      } else {
        bool res = await noInternetErrorDialog();

        print(
            'internetConnected checkInternetConnection--> wifi off internet, dialog response--->$res');
        if (res) {
          return true;
        }
      }
      return true;
    }
  }

  Future<bool> isConnectedInertNet() async {
    final connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      return false;
    }

    return true;
  }

  Future<bool> hasNetwork() async {
    // return false;
    try {
      final result = await InternetAddress.lookup('google.com');
      printDebugCustom('result hasNetwork--->$result');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }
}
