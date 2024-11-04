import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class SubscriptionTermConditionScreen extends StatelessWidget {
  const SubscriptionTermConditionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Terms & Conditions",
            centerTitle: false, isBackBtnShow: true),
        body: Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 25.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 15.h,
                ),
                Text(
                  "Please find the T&C for this package.",
                  style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize16.sp,
                      fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: 15.h,
                ),
                subscriptionRuleText(
                    "1. Your free subscription will be active for 30 days from the day of activation.\n\n2. Your daily rewards will be calculated on the basis of live MNT price at the time of free sign up.\n\n3. Daily rewards will be distributed as per the number of steps completed.\n\n4. To extend the validity of the free sign up rewards you need to referr 5 new IDs in the next month after your subscription expires.\n\n5. Your subscription will extend for the next 30 days from the last activated ID\n\n6. You will receive an extra benefit of level income from your referrals (50%) of the steps rewards they achieve.\nNote - This will be valid only for 30 days and will not be extended.\n\n7. If you get the paid subscription on the same I'd your free subscription rewards will stop with immediate effect."),
              ],
            ),
          ),
        ));
  }

  Widget subscriptionRuleText(String title) {
    return Text(
      title,
      style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
          fontSize: TextSizeUtility.textSize14.sp, fontWeight: FontWeight.w400),
    );
  }
}
