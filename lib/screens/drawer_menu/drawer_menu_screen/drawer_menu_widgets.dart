// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class DrawerTileWidget extends StatelessWidget {
  final String title;
  final bool isBgTypeBtn;
  final String image;
  final VoidCallback onTap;

  const DrawerTileWidget({
    super.key,
    this.isBgTypeBtn = false,
    required this.title,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Container(
          decoration: isBgTypeBtn
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(6.0),
                  gradient:
                      LinearGradient(colors: ColorUtility.blueGradientColor))
              : null,
          child: Padding(
            padding: EdgeInsets.only(
                left: 25.w, right: 25.w, top: 10.h, bottom: 10.h),
            child: Row(
              children: [
                SizedBox(
                  width: 22.w,
                  height: 22.w,
                  child: Image.asset(
                    image,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(width: 15.w),
                Expanded(
                  child: Text(
                    title,
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize16.sp,
                        color: ColorUtility.whiteColor),
                  ),
                ),
                isBgTypeBtn
                    ? Container()
                    : Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 20.sp,
                      )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Future<void> showDialogForLogout() async {
//   await showDialog(
//     context: Get.context!,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         backgroundColor: ColorUtility.bgColor,
//         titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
//         contentPadding: EdgeInsets.all(16.h),
//         shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
//         content: SizedBox(
//           width: double.infinity,
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Text("Are you sure \n you want to logout?",
//                     textAlign: TextAlign.center,
//                     style: StyleUtility.ts14white400Soro),
//               ),
//             ],
//           ),
//         ),
//         actionsAlignment: MainAxisAlignment.center,
//         actions: <Widget>[
//           Button(
//             onPressed: () {
//               Navigator.pop(context);
//               final UserController userController = Get.find();
//               userController.userLogout("Logout Successful", isTostShow: false);
//             },
//             buttonName: 'Yes',
//             btnWidth: getWidth(0.15),
//             btnHeight: getHeight(0.045),
//             btnfontsize: 12.sp,
//             borderRadius: borderRadiuscircular(3.r),
//           ),
//           sizedboxWidth(10),
//           Button(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             buttonName: 'No',
//             btnWidth: getWidth(0.15),
//             btnHeight: getHeight(0.045),
//             btnfontsize: 12.sp,
//             borderRadius: borderRadiuscircular(3.r),
//           ),
//         ],
//       );
//     },
//   );
// }
