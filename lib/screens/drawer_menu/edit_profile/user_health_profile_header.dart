import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class PersonalAndFitnessInfo extends StatelessWidget {
  const PersonalAndFitnessInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Divider(
            color: Colors.grey.shade300,
            thickness: 1.0,
          ),
          SizedBox(
            height: 24.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UserHealthProfileHeaderComon(
                imagePath: ImageUtility.personalProfileIcon,
                title: "Personal Info",
              ),
              GestureDetector(
                onTap: () {
                  Routes.updateHealthProfileScreen();
                },
                child: UserHealthProfileHeaderComon(
                  imagePath: ImageUtility.fitnessInfoIcon,
                  title: "Fitness Info",
                ),
              )
            ],
          ),
          SizedBox(
            height: 24.h,
          ),
          Divider(
            color: Colors.grey.shade300,
            thickness: 1.0,
          ),
        ],
      ),
    );
  }
}

class UserHealthProfileHeaderComon extends StatelessWidget {
  final String imagePath;
  final String title;
  const UserHealthProfileHeaderComon(
      {super.key, required this.imagePath, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: ColorUtility.color0D0D0E,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: ColorUtility.color4B4B4B,
          ),
          image: DecorationImage(
            image: AssetImage(
              ImageUtility.profileInfoBgImage,
            ),
            fit: BoxFit.cover,
          ),
        ),
        height: 106.h,
        width: 163.w,
        child: Column(
          children: [
            SizedBox(
              height: 16.h,
            ),
            SizedBox(width: 42.w, child: Image.asset(imagePath)),
            SizedBox(
              height: 12.h,
            ),
            Text(
              title,
              style: StyleUtility.soraNormalFFFFFTextStyle
                  .copyWith(fontSize: 14.sp),
            )
          ],
        ));
  }
}
