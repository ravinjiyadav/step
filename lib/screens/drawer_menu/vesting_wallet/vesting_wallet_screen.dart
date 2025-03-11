import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/vesting_wallet/vesting_wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/vesting_wallet/widgets/stake_plan_list_view.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/textfield/textfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class VestingWalletScreen extends StatefulWidget {
  const VestingWalletScreen({super.key});

  @override
  State<VestingWalletScreen> createState() => _VestingWalletScreenState();
}

class _VestingWalletScreenState extends State<VestingWalletScreen> {
  @override
  Widget build(BuildContext context) {
    final VestingWalletController controller = Get.find();

    return Scaffold(
        appBar: appbarOnlyTitleCenter("Vesting",
            centerTitle: false, isBackBtnShow: true),
        body: SafeArea(
            child: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(children: [
                Form(
                  key: controller.formKey,
                  child: Column(children: [
                    Row(
                      children: [
                        Text(
                          "Vesting Balance",
                          style: StyleUtility.soraBoldE8E8E8TextStyle
                              .copyWith(fontSize: 14.sp),
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        Text(
                          "1000",
                          style: StyleUtility.soraBoldE8E8E8TextStyle
                              .copyWith(fontSize: 14.sp),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    SimpleTextField(
                      controller: controller.amountController,
                      hintText: AppStrings.hintEnterAmount,
                      textInputType: TextInputType.number,
                      inputTextHeader: "Amount",
                      validators: (val) {
                        return validateVestingAmountrequired(val);
                      },
                    ),
                    SizedBox(
                      height: 25.h,
                    ),
                    StakePlanListView(),
                    SizedBox(
                      height: 30.h,
                    ),
                    CustomButton(
                      buttonText: "Stake Now",
                      onTap: () {
                        if (!controller.formKey.currentState!.validate()) {
                         
                        }
                      },
                    ),
                  ]),
                ),
                SizedBox(
                  height: 30.h,
                ),
                Container(
                  width: getWidth(),
                  padding: EdgeInsets.all(8.sp),
                  decoration: BoxDecoration(
                      border: Border(
                    bottom: BorderSide(
                      color: ColorUtility.color999999.withValues(alpha: 0.25),
                      width: 1.0,
                    ),
                    top: BorderSide(
                      color: ColorUtility.color999999.withValues(alpha: 0.25),
                      width: 1.0,
                    ),
                  )),
                  child: Text(
                    "Transaction History",
                    textAlign: TextAlign.center,
                    style: StyleUtility.ts16white400SoroFBF8FF,
                  ),
                ),
                ListView.builder(
                  itemCount: 10,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  // controller.vestingWalletHistoryList.length +
                  //     (controller.hasMore.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    // if (index ==
                    //         controller.vestingWalletHistoryList.length &&
                    //     controller.vestingWalletHistoryList.isNotEmpty) {
                    //   return SizedBox(
                    //       height: 200, child: circleProgressIndCustom());
                    // }

                    // var data = controller.vestingWalletHistoryList[index];
                    return Container(
                      margin: EdgeInsets.only(top: 20.0),
                      decoration: BoxDecoration(
                        color: ColorUtility.color151515,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 24.h,
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                            ),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(8.w),
                                  topLeft: Radius.circular(8.w),
                                ),
                                gradient: LinearGradient(
                                    colors: ColorUtility.borderColor30opacity)),
                            // child: Row(
                            //   children: [
                            //     Text(
                            //         "Released MNT",
                            //         style: StyleUtility
                            //             .soraRegular999999TextStyle
                            //             .copyWith(
                            //                 fontSize: TextSizeUtility
                            //                     .textSize12.sp)),
                            //     Container()
                            //   ],
                            // ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Amount",
                                      style: StyleUtility
                                          .soraRegular999999TextStyle
                                          .copyWith(
                                              fontSize: TextSizeUtility
                                                  .textSize10.sp),
                                    ),
                                    SizedBox(
                                      height: 7.h,
                                    ),
                                    Text(
                                      // "${data.amount ?? 0} MNT",
                                      "10 MNT",
                                      style: StyleUtility
                                          .soraRegular999999TextStyle
                                          .copyWith(
                                              color: ColorUtility.colorFBF8FF,
                                              fontSize: TextSizeUtility
                                                  .textSize12.sp),
                                    )
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Released Date",
                                      style: StyleUtility
                                          .soraRegular999999TextStyle
                                          .copyWith(
                                              fontSize: TextSizeUtility
                                                  .textSize10.sp),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Text(
                                      // data.releaseDate ?? "",
                                      "10 March 2025",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.colorFBF8FF,
                                              fontSize: TextSizeUtility
                                                  .textSize12.sp),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Status",
                                      style: StyleUtility
                                          .soraRegular999999TextStyle
                                          .copyWith(
                                              fontSize: TextSizeUtility
                                                  .textSize12.sp),
                                    ),
                                    SizedBox(
                                      height: 7.h,
                                    ),
                                    Text(
                                      // data.status ?? "",
                                      "Done",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.colorFBF8FF,
                                              // color:
                                              //     ColorUtility.color20CA3B,
                                              fontSize: TextSizeUtility
                                                  .textSize12.sp),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )
              ])),
        )));
  }
}
