import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class ReminderInnerScreen extends StatelessWidget {
  const ReminderInnerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            FooterGifWidget(),
            Padding(
              padding: EdgeInsets.all(16.sp),
              child: Column(
                children: [
                  SizedBox(height: 45.h,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 30.w,
                        height: 30.h,
                        padding: EdgeInsets.all(3.sp),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                        child: Image.asset(ImageUtility.waterIcon),
                      ),
                      SizedBox(width: 10.w),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "StepMint Reminder",
                            style: StyleUtility.soraRegularBDBDBDTextStyle
                                .copyWith(fontSize: 12.sp),
                          ),
                          Text(
                            "10:30 PM",
                            style: StyleUtility.soraSemiBoldFFFFFTextStyle
                                .copyWith(fontSize: 14.sp),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.sp),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.sp),
                      gradient: LinearGradient(
                        colors: ColorUtility.borderButtonColor10opacity,
                      ),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        Text(
                          "Time to Hydrate",
                          style: StyleUtility.soraSemiBoldFFFFFTextStyle
                              .copyWith(fontSize: 22.sp),
                        ),
                        SizedBox(height: 15.h),
                        Text(
                          "Time for a sip! Your body will thank you Drink 300ml now!sbhfhjhsdhuhsggasiiaddiogif",
                          textAlign: TextAlign.center,
                          style: StyleUtility.soraRegular7D7D7DTextStyle
                              .copyWith(fontSize: 16.sp),
                        ),
                        SizedBox(height: 15.h),
                        Container(
                          width: 120.w,
                          height: 120.h,
                          padding: EdgeInsets.all(3.sp),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                          child: Image.asset(ImageUtility.waterIcon),
                        ),
                        SizedBox(height: 15.h),
                        CustomButton(
                          buttonText: 'Done',
                          onTap: () {
                            Get.back();
                          },
                          buttonType: ButtonType.borderType,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
