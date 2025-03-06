import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:step_app/utilities/const_funtions.dart';
import '../../../utilities/color_utility.dart';
import '../../../utilities/style_utility.dart';

// Future<bool> showdialogLdpQrCodeView(
//     String ldpOneQrCodeNumber, String ldpTwoQrCodeNumber) async {
//   final showPopUp = await showDialog(
//     context: Get.context!,
//     barrierDismissible: false,
//     builder: (BuildContext context) {
//       return PopScope(
//         canPop: false,
//         child: AlertDialog(
//           backgroundColor: ColorUtility.bgColor,
//           titlePadding: EdgeInsets.all(16.sp).copyWith(bottom: 0.h),
//           contentPadding: EdgeInsets.all(16.sp).copyWith(top: 0, bottom: 10.h),
//           shape:
//               RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
//           insetPadding: EdgeInsets.all(16.w),
//           title: Center(
//             child: Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     InkWell(
//                       onTap: () {
//                         Get.back();
//                       },
//                       child: Padding(
//                         padding: EdgeInsets.all(3.sp),
//                         child: Icon(
//                           Icons.close,
//                           color: Colors.white,
//                           size: 26.sp,
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//                 Text(
//                   "Qr Code",
//                   style: StyleUtility.ts16white400SoroFBF8FF
//                       .copyWith(fontSize: 24.sp, fontWeight: FontWeight.w500),
//                 ),
//                 sizedboxheight(10),
//                 Divider(
//                   color: ColorUtility.color999999 .withValues(alpha:0.20),
//                 ),
//               ],
//             ),
//           ),
//           content: SingleChildScrollView(
//             child: SizedBox(
//               width: double.infinity,
//               height:
//               ldpOneQrCodeNumber != "" && ldpTwoQrCodeNumber != ""
//                   ? 500.h
//                   : 300.h,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   // Text("Please scan the QR code shown on your screen.",
//                   //     textAlign: TextAlign.left,
//                   //     style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
//                   //         color: ColorUtility.colorE8E8E8, fontSize: 15.sp)),
//                   ldpOneQrCodeNumber == ""
//                       ? Container()
//                       : showQrCodeImageWithCode("LDP 1", ldpOneQrCodeNumber),
//                   ldpTwoQrCodeNumber == ""
//                       ? Container()
//                       : showQrCodeImageWithCode("LDP 2", ldpTwoQrCodeNumber),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     },
//   );
//
//   return showPopUp ?? false;
// }

Future<bool> showdialogLdpQrCodeViewNew(
    String title, String codeNumber,String date) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return PopScope(
        canPop: false,
        child: AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(16.sp).copyWith(bottom: 0.h),
          contentPadding: EdgeInsets.all(16.sp).copyWith(top: 0, bottom: 10.h),
          shape:
          RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          insetPadding: EdgeInsets.all(16.w),
          title: Center(
            child: Column(
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "QR Code",
                      style: StyleUtility.ts16white400SoroFBF8FF
                          .copyWith(
                        //  fontSize: 24.sp,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500),
                    ),
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Padding(
                        padding: EdgeInsets.all(3.sp),
                        child: Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 26.sp,
                        ),
                      ),
                    )
                  ],
                ),

                // Text(
                //   "QR Code",
                //   style: StyleUtility.ts16white400SoroFBF8FF
                //       .copyWith(fontSize: 24.sp, fontWeight: FontWeight.w500),
                // ),
                sizedboxheight(10),
                Divider(
                  color: ColorUtility.color999999 .withValues(alpha:0.20),
                ),
              ],
            ),
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              width: double.infinity,
              height:

              300.h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  showQrCodeImageWithCode(title, codeNumber,date),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );

  return showPopUp ?? false;
}




Widget showQrCodeImageWithCode(String title, String qrCodeNumber,String date) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text(title,
          textAlign: TextAlign.left,
          style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
              color: ColorUtility.whiteColor,
              fontWeight: FontWeight.w600,
              fontSize: 15.sp)),
      sizedboxheight(10),
      Align(
        alignment: Alignment.center,
        child: Container(
          // width: 140.h,
          // height: 140.h,
            width: 160.h,
            height: 160.h,
            padding: EdgeInsets.all(10.sp),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: borderRadiuscircular(8.r)),
            child: PrettyQrView(
              qrImage: QrImage(QrCode.fromData(
                data: qrCodeNumber,
                errorCorrectLevel: QrErrorCorrectLevel.H,
              )),
              decoration: const PrettyQrDecoration(),
            )),
      ),
      sizedboxheight(10),
      Align(
        alignment: Alignment.center,
        child: Text("Code : $qrCodeNumber",
            textAlign: TextAlign.center,
            style: StyleUtility.ts16white400SoroFBF8FF
                .copyWith(color: ColorUtility.colorE8E8E8, fontSize: 14.sp)),
      ),

      Align(
        alignment: Alignment.center,
        child: Text("Generated Date : $date",
            textAlign: TextAlign.center,
            style: StyleUtility.ts16white400SoroFBF8FF
                .copyWith(color: ColorUtility.colorE8E8E8, fontSize: 14.sp)),
      ),
    ],
  );
}
