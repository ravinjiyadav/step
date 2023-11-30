import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/claim_reward/claim_reward_widget.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class ClaimRewardScreen extends StatelessWidget {
  const ClaimRewardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Redeem MNT Tokens"),
        body: SafeArea(
            child: Padding(
                padding: EdgeInsets.all(8.w),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      sizedboxheight(16.0),
                      SizedBox(
                        height: 10.h,
                      ),
                      Container(
                        alignment: Alignment.center,
                        child: Image.asset(ImageUtility.claimRewardImage,
                            width: MediaQuery.of(context).size.width),
                      ),
                      SizedBox(
                        height: 24.h,
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "MNT Token You Earned ",
                          style: StyleUtility.soraBoldE8E8E8TextStyle.copyWith(
                              fontSize: TextSizeUtility.textSize16.sp),
                        ),
                      ),
                      sizedboxheight(15.h),
                      stepMintClaim(),
                      sizedboxheight(35.h),
                      CustomButton(
                        buttonText: "Claim Now",
                      )
                    ]))));
  }
}
