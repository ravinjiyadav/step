import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:dio/dio.dart' as dio;
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart';

bool apiPeramBool(dynamic perm) {
  return (bool.tryParse(perm.toString()) ?? false);
}

String apiPeramString(dynamic perm) {
  return (perm ?? '').toString();
}

int apiPeramInt(dynamic perm) {
  return (perm ?? -1);
}

num apiPeramNumber(dynamic perm) {
  return (num.tryParse(perm.toString()) ?? 0);
}

String dateTimeFormatedDMMHHMMAm(dynamic datetime) {
  if (datetime == null ||
      datetime == "" ||
      datetime == "null" ||
      datetime == Null) return '';

  DateTime dateCome = DateTime.parse(datetime);

  // return DateFormat('d MMM, hh:mm a').format(dateCome); //25 May, 10:04 AM
  return DateFormat('d MMM yyyy').format(dateCome); //25 May, 10:04 AM
}

Future<dio.MultipartFile?> getMultiPartFile(String imagePath) async {
  dio.MultipartFile? multipartFileProfilePic;
  if (imagePath != '') {
    final mimeType = lookupMimeType(imagePath) ?? 'image/jpeg'; // 'image/jpeg'
    List mediaType = mimeType.split('/');
    multipartFileProfilePic = await dio.MultipartFile.fromFile(imagePath,
        filename: basename(imagePath),
        contentType: MediaType(mediaType[0], mediaType[1]));
  }
  printDebugCustom(
      'multipartFileProfilePic filename-->${multipartFileProfilePic?.filename}');
  return multipartFileProfilePic;
}

// api error dialog
showdialogApiError(String erroText, {String title = 'Error'}) {
  return showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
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
              Icon(
                title == 'Error' ? Icons.error_outline : Icons.check,
                color: title == 'Error' ? Colors.red : Colors.green,
                size: 24.h,
              ),
              sizedboxWidth(5.0),
              Expanded(
                child: Text(erroText,
                    textAlign: TextAlign.left,
                    style: StyleUtility.ts14white400Soro),
              ),
            ],
          ),
        ),
        actions: <Widget>[
          Button(
            onPressed: () {
              Get.back();
            },
            buttonName: 'Ok',
            btnWidth: getWidth(0.15),
            btnHeight: getHeight(0.05),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
        ],
      );
    },
  );
}

// deleteAccount
Future<bool> showdialogDeleteAccount() async {
  final showPopUp = await showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        // title: Center(
        //   child: Text(
        //     "Delete Account",
        //     style: StyleUtility.ts16white700SoroFBF8FF,
        //   ),
        // ),
        content: SizedBox(
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Text("Are you sure \n you want to delete this account?",
                    textAlign: TextAlign.center,
                    style: StyleUtility.ts14white400Soro),
              ),
            ],
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: <Widget>[
          Button(
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            buttonName: 'Yes',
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
      );
    },
  );

  return showPopUp ?? false;
}

// confimation dialog
Future<bool> showdialogDeleteAccount2(
    String title, String text, DialogType dialogType) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        // title: Text(
        //   title,
        //   style: StyleUtility.ts16white700SoroFBF8FF,
        // ),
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
            onPressed: () {
              Navigator.of(context).pop(true);
            },
            buttonName:
                dialogType == DialogType.deleteAcountConf ? "Proceed " : 'Yes',
            btnWidth: getWidth(0.23),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
          sizedboxWidth(10),
          Button(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            buttonName:
                dialogType == DialogType.deleteAcountConf ? "Cancel " : 'No',
            btnWidth: getWidth(0.23),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
        ],
      );
    },
  );

  return showPopUp ?? false;
}

// api error dialog
showDialogExitAppForTime({required String title, required String description}) {
  return showDialog(
    barrierDismissible: false,
    context: Get.context!,
    builder: (BuildContext context) {
      return WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
          contentPadding: EdgeInsets.all(16.h),
          shape:
              RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          title: Text(
            // "Device time not correct.",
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
                  child: Text(
                      // "Your device time is not correct please correct it.",
                      description,
                      textAlign: TextAlign.left,
                      style: StyleUtility.ts14white400Soro),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            Button(
              onPressed: () {
                SystemNavigator.pop();
              },
              buttonName: 'Ok',
              btnWidth: getWidth(0.15),
              btnHeight: getHeight(0.05),
              btnfontsize: 12.sp,
              borderRadius: borderRadiuscircular(3.r),
            ),
          ],
        ),
      );
    },
  );
}
