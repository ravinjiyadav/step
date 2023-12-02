// ignore_for_file: use_build_context_synchronously

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/connectivity_plus/connectivity_plus_controller.dart';
import 'package:step_app/utilities/image_utility.dart';

// show dialog screenshot
Future<bool> noInternetErrorDialog() async {
  final showPopUp = await showDialog(
    context: Get.context!,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return WillPopScope(
        onWillPop: () {
          return Future(() => false);
        },
        child: AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          content: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                  width: 200.h,
                  height: 200.h,
                  child: Image.asset(ImageUtility.noInternetImage)),
              const SizedBox(height: 15),
              const Text(
                "Whoops!",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              const Text(
                "No internet connection found.",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),
              Text(
                "Check your connection and try again.",
                style: TextStyle(fontSize: 12.sp),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              ElevatedButton(
                child: const Text("Try Again"),
                onPressed: () async {
                  ConnectivityPlusController connectivityPlusController =
                      Get.find();
                  bool res = await connectivityPlusController
                      .checkInternetConnection(showSnak: true);

                  print('res connectivity dialog result --->$res');
                  Navigator.of(context).pop(true);

                  // final connectivityResult =
                  //     await Connectivity().checkConnectivity();
                  // if (connectivityResult == ConnectivityResult.none) {
                  //   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  //       content:
                  //           Text('Please turn on your wifi or mobile data'))

                  //           );
                  // } else {
                  //   Navigator.of(context).pop(true);
                  // }
                },
              )
            ],
          ),
        ),
      );
    },
  );

  return showPopUp ?? 0;
}
