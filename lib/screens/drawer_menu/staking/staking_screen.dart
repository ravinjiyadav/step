import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/staking/staking_controller.dart';
import 'package:step_app/screens/drawer_menu/staking/widgets/stake_history_listview.dart';
import 'package:step_app/screens/drawer_menu/staking/widgets/stake_view.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class StakingScreen extends StatefulWidget {
  const StakingScreen({super.key});

  @override
  State<StakingScreen> createState() => _StakingScreenState();
}

class _StakingScreenState extends State<StakingScreen> {
  @override
  Widget build(BuildContext context) {
    final StakingController controller = Get.find();
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Staking",
            centerTitle: false, isBackBtnShow: true),
        body: SafeArea(
            child: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(children: [
                StakeView(
                  controller: controller,
                ),
                SizedBox(
                  height: 30.h,
                ),
               StakeHistoryListview()
              ])),
        )));

    // body: SafeArea(
    //   child: Padding(
    //     padding: EdgeInsets.all(16.0),
    //     child: Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         Platform.isIOS
    //             ? Container()
    //             :
    //         SizedBox(
    //           height: 60.h,
    //           width: getWidth(),
    //           child: Image.asset(ImageUtility.comingSoonImage),
    //         ),
    //         SizedBox(height: 25.h),
    //         Text("Terms & Conditions : ",
    //             style: StyleUtility.soraRegularFFFFFTextStyle
    //                 .copyWith(fontSize: 16.sp)),
    //         SizedBox(height: 15.h),
    //         BulletPoints(
    //           text:
    //               "Users can stake funds from the Vesting Wallet to earn additional rewards based on the selected staking period.",
    //         ),
    //         BulletPoints(
    //           text:
    //               "Staking Plans & Rates  -  12 Months - 5% APR, 24 Months - 7% APR, and for 36 Months - 12% APR.",
    //         ),
    //         BulletPoints(
    //           text:
    //               "To participate, users must stake at least the minimum amount set by the admin.",
    //         ),
    //         BulletPoints(
    //           text:
    //               "Once the staking period ends, the original amount along with staking rewards amount will be transferred to the StepMint Wallet once claimed by the user.",
    //         ),
    //         BulletPoints(
    //           text:
    //               "If the user does not stake, the balance will remain locked in the Vesting Wallet for 365 days.",
    //         )
    //       ],
    //     ),
    //   ),
    // ),
    // );
  }
}


 // SimpleTextField(
                      //   controller: controller.amountController,
                      //   hintText: AppStrings.hintEnterAmount,
                      //   textInputType: TextInputType.number,
                      //   inputTextHeader: "",
                      //   validators: (val) {
                      //     return validateVestingAmountrequired(val);
                      //   },
                      // ),
                    