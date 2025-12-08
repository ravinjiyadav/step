import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

// class StaticsWidget extends StatelessWidget {
//   final String text, buttonText;

//   StaticsWidget({
//     super.key,
//     required this.text,
//     required this.buttonText,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 109.h,
//       padding: EdgeInsets.all(20.w),
//       decoration: BoxDecoration(
//         image: DecorationImage(
//             image: ExactAssetImage(ImageUtility.staticsBgImg),
//             fit: BoxFit.cover),
//         borderRadius: BorderRadius.circular(8.0),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Row(
//             children: [
//               Text(text,
//                   style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
//                       fontSize: 12.sp,
//                       color: ColorUtility.colorFBF8FF,
//                       fontWeight: FontWeight.w700)),
//               SizedBox(
//                 width: 5.w,
//               ),
//               SizedBox(
//                 width: 17.w,
//                 child: Image.asset(ImageUtility.coinIcon),
//               )
//             ],
//           ),
//           Text(
//             buttonText,
//             textAlign: TextAlign.center,
//             style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//                 fontSize: TextSizeUtility.textSize14.sp,
//                 color: ColorUtility.color999999),
//           ),
//         ],
//       ),
//     );
//   }
// }

class StaticsWidget extends StatelessWidget {
  final String? anantText;
  final bool? isAnantVisible;
  final bool? isMntVisible;
  final String? text;
  final String title;

  StaticsWidget({
    super.key,
    this.isAnantVisible,
    this.isMntVisible,
    this.anantText,
    this.text,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 142.h,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: ExactAssetImage(ImageUtility.staticsBgImg),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          isAnantVisible == true
              ? Row(
                  children: [
                    Text(
                      anantText ?? "",
                      style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: ColorUtility.colorFBF8FF,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 5.w),
                    SizedBox(
                      width: 17.w,
                      child: Image.asset(ImageUtility.anantCoinIcon),
                    ),
                  ],
                )
              : SizedBox(width: 0, height: 0),

          isMntVisible == true
              ? Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: Row(
                    children: [
                      Text(
                        text ?? "",
                        style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                          fontSize: 12.sp,
                          color: ColorUtility.colorFBF8FF,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      SizedBox(
                        width: 17.w,
                        child: Image.asset(ImageUtility.coinIcon),
                      ),
                    ],
                  ),
                )
              : SizedBox(width: 0, height: 0),

          SizedBox(height: 10.h),
          Text(
            title,
            textAlign: TextAlign.center,
            style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
              fontSize: TextSizeUtility.textSize14.sp,
              color: ColorUtility.color999999,
            ),
          ),
        ],
      ),
    );
  }
}
