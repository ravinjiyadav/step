import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class HealthMetrixActivityScreen extends StatelessWidget {
  const HealthMetrixActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20.h),
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: (){
                  Routes.bmiBmrDetailScreen();
                },
                child: HealthMetrixCommonContainer(
                  image: ImageUtility.bmrIcon,
                  title: 'BMI',
                  value: '23.4',
                  textUnit: 'Normal',
                ),
              ),
            ),
            SizedBox(width: 20.w),
            Expanded(
              child: HealthMetrixCommonContainer(
                image: ImageUtility.bmiIcon,
                title: 'BMR',
                value: '23.4',
                textUnit: 'Normal',
              ),
            ),
          ],
        ),
        SizedBox(height: 20.h),
        Row(
          children: [
            Expanded(
              child: HealthMetrixCommonContainer(
                image: ImageUtility.bmrIcon,
                title: 'BMI',
                value: '23.4',
                textUnit: 'Normal',
              ),
            ),
            SizedBox(width: 20.w),
            Expanded(
              child: HealthMetrixCommonContainer(
                image: ImageUtility.bmrIcon,
                title: 'BMR',
                value: '23.4',
                textUnit: 'Normal',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class HealthMetrixCommonContainer extends StatelessWidget {
  final String image;
  final String title;
  final String value;
  final String textUnit;
  const HealthMetrixCommonContainer({
    super.key,
    required this.image,
    required this.title,
    required this.value,
    required this.textUnit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 167.h,

      padding: EdgeInsets.all(10.h),
      decoration: BoxDecoration(
        color: ColorUtility.color0D0D0E,
        border: Border.all(
          color: ColorUtility.colorFFFFF.withAlpha(30),
          width: 2.w,
        ),
        borderRadius: BorderRadius.circular(13.r),
        image: DecorationImage(
          image: ExactAssetImage(ImageUtility.staticsBgImg),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 42.h, child: Image.asset(image)),
          SizedBox(height: 10.h),
          Text(
            title,
            style: StyleUtility.soraRegularC3C3C3TextStyle.copyWith(
              fontSize: 16.sp,
            ),
          ),
          Text(
            value,
            style: StyleUtility.soraBoldFFFFFTextStyle.copyWith(
              fontSize: 22.sp,
            ),
          ),
          Text(
            textUnit,
            style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
              fontSize: 16.sp,
            ),
          ),
        ],
      ),
    );
  }
}
