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
                    "1. Your free subscription will be active for 30 days from the activation date.\n\n2. 10 USDT worth of MNT tokens on the Time of sign up will be distributed monthly.\n\n3. Rewards will be distributed according to the number of steps completed each day.\n\n4. To extend the validity of your free sign-up rewards, you need to refer five new accounts within one month after your subscription expires.\n\n5.To qualify for the Loyalty Income, please ensure you complete a daily goal of 10,000 steps.\n\n6. Your subscription will be extended for an additional 30 days from the last activated referral.\n\n7. You will receive an extra benefit of 50% of the step rewards achieved by your referrals. This benefit will be valid for 30 days and will not be extended.\n\n8. If you purchase a paid subscription on the same account, your free subscription rewards will stop immediately."),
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
