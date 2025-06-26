import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class BmiInfoWidget extends StatelessWidget {
  const BmiInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'BMI Information',
            style: StyleUtility.soraSemiBoldFFFFFTextStyle.copyWith(
              fontSize: 16.sp,
            ),
          ),
          BMIInfoSingleData(
            image: ImageUtility.bmrIcon,
            title: 'BMR',
            description: 'Basal Metabolic Rate',
            value: '1756',
          ),
          BMIInfoSingleData(
            image: ImageUtility.caloriIcon,
            title: 'TDEE',
            description: 'Total Daily Energy Expenditure',
            value: '1756',
          ),
          BMIInfoSingleData(
            image: ImageUtility.targetIcon,
            title: 'Goal',
            description: 'Basal Metabolic Rate',
            value: '1756',
          ),
        ],
      ),
    );
  }
}

class BMIInfoSingleData extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final String value;
  const BMIInfoSingleData({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 22.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5.w),
                      color: ColorUtility.color56E3FF.withAlpha(10),
                    ),
                    height: 40.h,
                    child: Image.asset(image),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        description,
                        style: StyleUtility.soraRegular7D7D7DTextStyle.copyWith(
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Text(
              '$value Kcal',
              style: StyleUtility.soraRegularE8E8E8TextStyle.copyWith(
                fontSize: 16.sp,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// class BMIInfoSingleData extends StatelessWidget {
//   final String image;
//   final String title;
//   final String description;
//   final String value;

//   const BMIInfoSingleData({
//     super.key,
//     required this.image,
//     required this.title,
//     required this.description,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(top: 22.h),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           // Icon container
//           Container(
//             padding: EdgeInsets.all(8.w),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(5.w),
//               color: ColorUtility.color56E3FF.withAlpha(10),
//             ),
//             height: 40.h,
//             width: 40.h,
//             child: Image.asset(image),
//           ),
//           SizedBox(width: 12.w),

//           // Text Column with Flexible
//           Flexible(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
//                     fontSize: 16.sp,
//                   ),
//                 ),
//                 Text(
//                   description,
//                   style: StyleUtility.soraRegular7D7D7DTextStyle.copyWith(
//                     fontSize: 14.sp,
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                   maxLines: 1,
//                 ),
//               ],
//             ),
//           ),

//           SizedBox(width: 8.w),

//           // Value text
//           Text(
//             '$value Kcal',
//             style: StyleUtility.soraRegularE8E8E8TextStyle.copyWith(
//               fontSize: 16.sp,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
