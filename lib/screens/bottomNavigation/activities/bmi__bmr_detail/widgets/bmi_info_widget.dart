import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class BmiInfoWidget extends StatelessWidget {
  final ActivitiesController controller;
  const BmiInfoWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            controller.id.value == 1 ? 'BMI Information' : 'BMR Information',
            style: StyleUtility.soraSemiBoldFFFFFTextStyle.copyWith(
              fontSize: 16.sp,
            ),
          ),
          BMIInfoSingleData(
            image: controller.id.value == 2
                ? ImageUtility.bmiIcon
                : ImageUtility.bmrIcon,
            title: controller.id.value == 2 ? 'BMI' : 'BMR',
            description: controller.id.value == 2
                ? controller.calculateHealthMetrix.value.data?.bmi?.description
                          .toString() ??
                      ''
                : controller.calculateHealthMetrix.value.data?.bmr?.description
                          .toString() ??
                      '',
            // 'Basal Metabolic Rate',
            value: controller.id.value == 2
                ? controller.calculateHealthMetrix.value.data?.bmi?.value
                          .toString() ??
                      ''
                : controller.calculateHealthMetrix.value.data?.bmr?.value
                          .toString() ??
                      '',
          ),
          BMIInfoSingleData(
            image: ImageUtility.caloriIcon,
            title: 'TDEE',
            description:
                controller
                    .calculateHealthMetrix
                    .value
                    .data
                    ?.tdee
                    ?.description ??
                '',
            // 'Total Daily Energy Expenditure',
            value:
                '${controller.calculateHealthMetrix.value.data?.tdee?.value.toString()}' ??
                '',
          ),
          BMIInfoSingleData(
            image: ImageUtility.targetIcon,
            title: 'Goal',
            description:
                controller
                    .calculateHealthMetrix
                    .value
                    .data
                    ?.goals
                    ?.description ??
                '',
            //  'Basal Metabolic Rate',
            value:
                '${controller.calculateHealthMetrix.value.data?.goals?.goal.toString()}',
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 22.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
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
            SizedBox(width: 10.w,),
            Expanded(
              child: Column(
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
