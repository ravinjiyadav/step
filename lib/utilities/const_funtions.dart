// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'dart:convert';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/widgets/graident_text.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:device_info_plus/device_info_plus.dart';

double getWidth([double size = 1.0]) {
  return Get.width * size;
}

double getHeight([double size = 1.0]) {
  return Get.height * size;
}

Widget sizedboxGetwidth([double width = 0.1]) {
  return SizedBox(width: Get.width * width);
}

Widget sizedboxGetheight([double height = 0.1]) {
  return SizedBox(height: Get.height * height);
}

Widget sizedboxheight(double height) {
  return SizedBox(height: height.h);
}

Widget sizedboxWidth(double width) {
  return SizedBox(width: width.w);
}

double heightwithoutAppbar(context) {
  return MediaQuery.of(context).size.height -
      AppBar().preferredSize.height -
      MediaQuery.of(context).padding.top -
      MediaQuery.of(context).padding.bottom;
}

BorderRadius borderRadiuscircular(var radius) {
  return BorderRadius.circular(double.parse(radius.toString()));
}

DecorationImage decorationAssetImage(String assetPath) {
  return DecorationImage(image: AssetImage(assetPath), fit: BoxFit.fill);
}

removeFocusTwo({BuildContext? context}) {
  if (Platform.isAndroid) {
    FocusScope.of(context ?? Get.context!).requestFocus(FocusNode());
  } else {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  // FocusManager.instance.primaryFocus?.unfocus();
}

// String hourMinReadFormate1(int minutes) {
//   var d = Duration(minutes: minutes);
//   List<String> parts = d.toString().split(':');
//   return '${parts[0].padLeft(2, '0')}:${parts[1].padLeft(2, '0')}';
// }

// String hourMinReadFormate(int minutes) {
//   final duration = Duration(minutes: minutes);
//   final zero = DateTime(0);
//   final dateTime = zero.add(duration);

//   if (dateTime.hour == 0) {
//     return '${dateTime.minute} minutes';
//   } else {
//     return '${dateTime.hour} hour ${dateTime.minute} minutes';
//   }
// }

String convertMinutesToHoursAndMinutes(int totalMinutes) {
  int hours = totalMinutes ~/ 60; // Get the whole number of hours
  int minutes = totalMinutes % 60; // Get the remaining minutes
  if (hours == 0) {
    return '$minutes minute${minutes == 1 ? '' : 's'}';
  }
  return '$hours hour${hours == 1 ? '' : 's'} $minutes minute${minutes == 1 ? '' : 's'}';
}

String base64StringEncode(String str) {
  var bytes = utf8.encode(str);
  return base64.encode(bytes);
}

// String base64StringDecode(String base64Str) {
//   var decodedBbytes = base64.decode(base64Str);
//   return utf8.decode(decodedBbytes);
// }

Widget cachedNetworkImageCustom(String imgUrl,
    {String errorImgUrl = '',
    bool fit = false,
    IconData errorIcon = Icons.error}) {
  return imgUrl == '' ||
          imgUrl == 'null' ||
          imgUrl == ApiEndPoint.imageBaseURLProfilePic ||
          imgUrl == ApiEndPoint.imageBaseURLNft
      ? errorImgUrl == ''
          ? Icon(
              errorIcon,
              size: 17.sp,
              color: Colors.white,
            )
          : Image.asset(
              errorImgUrl,
              fit: BoxFit.contain,
            )
      : CachedNetworkImage(
          imageUrl: imgUrl,
          placeholder: (context, url) =>
              const Center(child: CircularProgressIndicator()),
          errorWidget: (context, url, error) => errorImgUrl == ''
              ? const Icon(
                  Icons.error,
                  color: Colors.red,
                )
              : Image.asset(
                  errorImgUrl,
                  fit: BoxFit.contain,
                ),
          fit: fit ? BoxFit.contain : BoxFit.cover,
        );
}

BoxBorder borderCustom(
    {Color? color, double? width, bool isTransperent = false}) {
  return Border.all(
      color: isTransperent ? Colors.transparent : color ?? Colors.white24,
      width: isTransperent ? 0.0 : width ?? getHeight(0.001));
}

Widget titleValueRowWidget(String title, String value,
    {bool isCopy = false, bool isShortView = false}) {
  // String orignalValue = value;
  if (value.length > 8 && isShortView) {
    value =
        '${value.substring(0, 4)}....${value.substring(value.length - 4, value.length)}';
  }
  return value == ''
      ? Container()
      : Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$title : ",
              style: StyleUtility.ts12white300Soro,
            ),
            Expanded(
              child: Text(
                value,
                style:
                    StyleUtility.ts14white400Soro.copyWith(fontSize: 12.9.sp),
              ),
            ),
            isCopy
                ? InkWell(
                    onTap: () {
                      Clipboard.setData(
                          ClipboardData(text: isShortView ? value : value));
                      AppNotifier.showSuccessSnackBar(
                          message: AppStrings.toastTextCopied);
                    },
                    child: SizedBox(
                      height: getHeight(0.028),
                      width: getWidth(0.07),
                      child: const Icon(Icons.copy),
                    ))
                : Container()
          ],
        );
}

// Widget noteTextWidget(String title, String value) {
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.start,
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         "$title : ",
//         style: StyleUtility.ts14white400Soro.copyWith(height: 0.9),
//       ),
//       Expanded(
//         child: Text(
//           value,
//           style: StyleUtility.ts12white300Soro,
//         ),
//       ),
//     ],
//   );
// }

String getFormattedText(String fullText) {
  if (fullText.length >= 8) {
    String firstFour = fullText.substring(0, 4);
    String lastFour = fullText.substring(fullText.length - 4);
    return "$firstFour...$lastFour";
  } else {
    return fullText; // Handle cases where the string has less than 8 characters
  }
}

Widget getAddreeLast4digitWidget(String fullText, {bool? gradienText}) {
  String address = "";
  if (fullText.length >= 8) {
    String firstFour = fullText.substring(0, 4);
    String lastFour = fullText.substring(fullText.length - 4);
    address = "$firstFour...$lastFour";
  }
  return Row(
    children: [
      gradienText == true
          ? GradientText(
              address,
              style: StyleUtility.ts14white400Soro,
              gradient: LinearGradient(colors: [
                Color(0xFF53CFD2),
                Color(0xFFC8219C),
                Color(0xFF5C65E1),
              ]),
            )
          : Text(
              address,
              style: StyleUtility.soraRegularFFFFFTextStyle
                  .copyWith(fontSize: 12.sp),
            ),
      sizedboxWidth(3),
      GestureDetector(
          onTap: () async {
            await Clipboard.setData(ClipboardData(text: fullText));
            AppNotifier.showSuccessSnackBar(message: "Copied $fullText");
          },
          child: Icon(Icons.copy,
              size: 16.sp,
              color: gradienText == true
                  ? ColorUtility.color5C65E1
                  : ColorUtility.colorFFFFF))
    ],
  );
}

Future<void> launchUrlMetamask(String url) async {
  try {
    if (await launchUrlString(url, mode: LaunchMode.externalApplication)) {
      await launchUrlString(url, mode: LaunchMode.externalApplication);
    }
  } catch (err) {
    AppLogger.logD('err --->$err');
  }
}

Future<void> launchUrlBrowser(String url) async {
  try {
    if (await launchUrlString(url)) {
      await launchUrlString(url);
    }
  } catch (err) {
    AppLogger.logD('err --->$err');
  }
}

/// device info
bool deviceTypeIsIos() {
  return Platform.isAndroid ? false : true;
  // return true;
}

Future<int> deviceVersionAndroid() async {
  if (Platform.isAndroid) {
    DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    final androidInfo = await deviceInfoPlugin.androidInfo;
    return androidInfo.version.sdkInt;
  } else {
    return 0;
  }
}

// Future<String> deviceNameGet() async {
//   String deviceName = "";
//   DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
//   if (Platform.isAndroid) {
//     // Android-specific code

//     AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
//     deviceName = androidInfo.model;
//     AppLogger.logD('Running on ${androidInfo.model}'); // e.g. "Moto G (4)"
//   } else if (Platform.isIOS) {
//     IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
//     deviceName = iosInfo.utsname.machine;
//     AppLogger.logD('Running on ${iosInfo.utsname.machine}'); // e.g. "iPod7,1"
//     // iOS-specific code
//   }

//   return deviceName;
// }

// Widget textWidgetWithPlusIcon(String text) {
//   return Row(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         '+',
//         style: TextStyle(color: Colors.blue, fontSize: 15.sp),
//       ),
//       sizedboxWidth(6.w),
//       Expanded(
//         child: Text(
//           text,
//           style: StyleUtility.ts12white300Soro,
//         ),
//       )
//     ],
//   );
// }

// Widget appBarRow(titleText) {
//   return Row(
//     children: [
//       InkWell(
//         onTap: () {
//           Get.back();
//         },
//         child: Icon(
//           Icons.arrow_back_ios,
//           color: ColorUtility.whiteColor,
//           size: 25.h,
//         ),
//       ),
//       sizedboxWidth(22.w),
//       Text(
//         titleText,
//         style: StyleUtility.ts16white400SoroFBF8FF,
//       ),
//     ],
//   );
// }
// -----  widgets ------

// Widget containerImage() {
//   return Container(
//     width: 50.h,
//     height: 50.h,
//     decoration: BoxDecoration(
//         color: Colors.yellow,
//         borderRadius: borderRadiuscircular(10),
//         image: DecorationImage(image: AssetImage(ImageUtility.logo))),
//   );
// }

Widget textValueOnlyForAddressCopyIconWidget(String address) {
  return Row(
    children: [
      Text(
        getFormattedText(address),
        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
            color: ColorUtility.colorFBF8FF,
            fontSize: TextSizeUtility.textSize14.sp),
      ),
      sizedboxWidth(3),
      GestureDetector(
          onTap: () async {
            await Clipboard.setData(ClipboardData(text: address));
            AppNotifier.showSuccessSnackBar(
                message: "${AppStrings.toastCopied} $address");
            // copied successfully
          },
          child: Icon(
            Icons.copy,
            size: 18.sp,
            color: ColorUtility.colorFFFFF,
          ))
    ],
  );
}

Widget emailTextValueRowWidget(String title, String email) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        flex: 1,
        child: Text(
          title,
          style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
              color: ColorUtility.color999999,
              fontSize: TextSizeUtility.textSize12.sp),
        ),
      ),
      Expanded(
        flex: 2,
        child: Text(
          email,
          textAlign: TextAlign.end,
          style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
              color: ColorUtility.colorFBF8FF,
              fontSize: TextSizeUtility.textSize14.sp),
        ),
      )
    ],
  );
}
