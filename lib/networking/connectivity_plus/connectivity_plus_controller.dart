import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:step_app/networking/connectivity_plus/no_internet_dialog.dart';

class ConnectivityPlusController extends GetxController {
  Future<bool> checkInternetConnection(
      {bool showSnak = false, bool dialogAction = false}) async {
    bool isConnectedInternet = await isConnectedInertNet();

    if (isConnectedInternet == false) {
      if (showSnak) {
        final connectivityResult = await Connectivity().checkConnectivity();
        if (connectivityResult == ConnectivityResult.none) {
          noInternetErrorDialog();
          ScaffoldMessenger.of(Get.context!).showSnackBar(const SnackBar(
              content: Text('Please turn on your wifi or mobile data')));
        } else {
          Navigator.of(Get.context!).pop(true);
        }
      } else {
        bool res = await noInternetErrorDialog();
        if (res) {
          return true;
        }
      }

      return false;
    }

    bool isOnline = await hasNetwork();
    // if (dialogAction == false) {
    //   bool res1 = await noInternetErrorDialog();

    //   print('isOnline network---$isOnline ,res --->$res1');
    // }

    return true;
  }

  Future<bool> isConnectedInertNet() async {
    final connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      return false;
    }

    return true;
  }

  Future<bool> hasNetwork() async {
    return false;
    // try {

    //   final result = await InternetAddress.lookup('google.com');
    //   print('result hasNetwork--->$result');
    //   return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    // } on SocketException catch (_) {
    //   return false;
    // }
  }
}
