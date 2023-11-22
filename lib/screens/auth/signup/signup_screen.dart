import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/auth/signup/signup_widgets.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class SignUpSceen extends StatelessWidget {
  const SignUpSceen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back_ios,
            size: 20.h,
            color: ColorUtility.whiteColor,
          ),
        ),
      ),
      body: Column(
        children: [
          sizedboxGetheight(0.05),
          Container(
            margin: EdgeInsets.symmetric(
                horizontal: TextSizeUtility.scafoldPadding),
            width: getWidth(),
            height: getHeight(0.7),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                image: decorationAssetImage(ImageUtility.signupBg)),
            child: Column(
              children: [
                sizedboxheight(24),
                signupHeaderText(),
                sizedboxheight(24),
              ],
            ),
          )
        ],
      ),
    );
  }
}
