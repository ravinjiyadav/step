import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class StakingScreen extends StatefulWidget {
  const StakingScreen({super.key});

  @override
  State<StakingScreen> createState() => _StakingScreenState();
}

class _StakingScreenState extends State<StakingScreen> {
  @override
  Widget build(BuildContext context) {
    // final StakingController controller = Get.find();

    return Scaffold(
      appBar: appbarOnlyTitleCenter("Staking",
          centerTitle: false, isBackBtnShow: true),
      // body: SafeArea(
      //     child: SingleChildScrollView(
      //   child: Padding(
      //       padding: const EdgeInsets.all(16.0),
      //       child: Column(children: [
      //         Container(
      //           padding: EdgeInsets.all(10.w),
      //           decoration: BoxDecoration(
      //               borderRadius: BorderRadius.circular(12.w),
      //               border: Border.all(
      //                   color: ColorUtility.colorFFFFF.withValues(
      //                     alpha: 0.2,
      //                   ),
      //                   width: 2.0),
      //               gradient: LinearGradient(
      //                   colors: ColorUtility.borderButtonColor)),
      //           child: Form(
      //             key: controller.formKey,
      //             child: Column(children: [
      //               Text(
      //                 "Vesting Balance",
      //                 style: StyleUtility.soraBoldFBF8FFTextStyle
      //                     .copyWith(fontSize: 24.sp),
      //               ),
      //               SizedBox(
      //                 height: 8.h,
      //               ),
      //               Row(
      //                 mainAxisAlignment: MainAxisAlignment.center,
      //                 children: [
      //                   Text(
      //                     "Balance: ",
      //                     style: StyleUtility.soraRegular999999TextStyle
      //                         .copyWith(
      //                       fontSize: 14.sp,
      //                     ),
      //                   ),
      //                   Text(
      //                     "14562.824 MNT",
      //                     style: StyleUtility.soraRegular999999TextStyle
      //                         .copyWith(
      //                             fontSize: 14.sp,
      //                             color: ColorUtility.colorFFFFF),
      //                   ),
      //                 ],
      //               ),
      //               SizedBox(
      //                 height: 20.h,
      //               ),
      //               Row(
      //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                 children: [
      //                   Text("Amount",
      //                       style:
      //                           StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
      //                         fontSize: 16.sp,
      //                       )),
      //                   Text("Balance: 0.00MNT ",
      //                       style: StyleUtility.soraRegular999999TextStyle
      //                           .copyWith(
      //                               fontSize: 14.sp,
      //                               color: ColorUtility.colorE8E8E8))
      //                 ],
      //               ),
      //               // SimpleTextField(
      //               //   controller: controller.amountController,
      //               //   hintText: AppStrings.hintEnterAmount,
      //               //   textInputType: TextInputType.number,
      //               //   inputTextHeader: "",
      //               //   validators: (val) {
      //               //     return validateVestingAmountrequired(val);
      //               //   },
      //               // ),
      //               SizedBox(
      //                 height: 5.h,
      //               ),
      //               Container(
      //                 alignment: Alignment.center,
      //                 child: Row(
      //                   children: [
      //                     Expanded(
      //                       child: TextFormField(
      //                         controller: controller.amountController,
      //                         textAlign: TextAlign.start,
      //                         maxLines: 1,
      //                         style: StyleUtility.inputTextStyle,
      //                         textAlignVertical: TextAlignVertical.center,
      //                         readOnly: false,
      //                         validator: validateVestingAmountrequired,
      //                         onChanged: (String val) {
      //                           // controller.maxBtnClick(val);
      //                         },
      //                         keyboardType: TextInputType.numberWithOptions(
      //                             decimal: true),
      //                         inputFormatters: [
      //                           FilteringTextInputFormatter.allow(
      //                               RegExp(r'^(\d+)?\.?\d{0,2}'))
      //                         ],
      //                         decoration: InputDecoration(
      //                           floatingLabelBehavior:
      //                               FloatingLabelBehavior.never,
      //                           contentPadding: EdgeInsets.only(
      //                               left: 10.w, top: 2.h, right: 10.w),
      //                           filled: true,
      //                           fillColor: Colors.transparent,
      //                           hintStyle: StyleUtility.hintTextStyle,
      //                           hintText: AppStrings.hintEnterAmount,
      //                           labelStyle: StyleUtility.hintTextStyle,
      //                           suffixIcon: InkWell(
      //                             onTap: () {
      //                               //   controller.getAvalibleBalance();
      //                               // if (apiPeramDouble(controller.balanceAvaliable.value) <=
      //                               //     0) {
      //                               //   controller.amountcontroller.clear();
      //                               //   return;
      //                               // } else if (apiPeramDouble(
      //                               //         controller.balanceAvaliable.value) >=
      //                               //     1500) {
      //                               //   controller.amountcontroller.text = "1500";
      //                               // } else {
      //                               //   controller.amountcontroller.text =
      //                               //       controller.balanceAvaliable.value;
      //                               // }

      //                               // controller.maxBtnClick(controller.amountcontroller.text);
      //                             },
      //                             child: Container(
      //                               width: 83.w,
      //                               height: 20.h,
      //                               alignment: Alignment.center,
      //                               padding: EdgeInsets.all(4.0),
      //                               margin: EdgeInsets.all(8.0),
      //                               decoration: BoxDecoration(
      //                                 borderRadius:
      //                                     BorderRadius.circular(4.0),
      //                                 color: ColorUtility.colorFBF8FF,
      //                               ),
      //                               child: Text(
      //                                 "Max",
      //                                 style: StyleUtility.ts14white400Soro
      //                                     .copyWith(
      //                                         color:
      //                                             ColorUtility.color0D0D0E),
      //                               ),
      //                             ),
      //                           ),
      //                           border: OutlineInputBorder(
      //                             borderRadius: BorderRadius.circular(4.r),
      //                             borderSide: BorderSide(
      //                                 color: ColorUtility.colorFBF8FF
      //                                     .withValues(alpha: 0.30),
      //                                 width: 1),
      //                           ),
      //                           disabledBorder: OutlineInputBorder(
      //                             borderRadius: BorderRadius.circular(10.r),
      //                             borderSide: BorderSide(
      //                                 color: ColorUtility.colorFBF8FF
      //                                     .withValues(alpha: 0.30),
      //                                 width: 1),
      //                           ),
      //                           enabledBorder: OutlineInputBorder(
      //                             borderRadius: BorderRadius.circular(4.r),
      //                             borderSide: BorderSide(
      //                                 color: ColorUtility.colorFBF8FF
      //                                     .withValues(alpha: 0.30),
      //                                 width: 1),
      //                           ),
      //                           focusedBorder: OutlineInputBorder(
      //                             borderRadius: BorderRadius.circular(4.r),
      //                             borderSide: BorderSide(
      //                                 color: ColorUtility.colorFBF8FF
      //                                     .withValues(alpha: 0.30),
      //                                 width: 1),
      //                           ),
      //                           focusedErrorBorder: OutlineInputBorder(
      //                             borderRadius: BorderRadius.circular(4.r),
      //                             borderSide: BorderSide(
      //                                 color: ColorUtility.colorFBF8FF
      //                                     .withValues(alpha: 0.30),
      //                                 width: 1),
      //                           ),
      //                           errorBorder: OutlineInputBorder(
      //                             borderRadius: BorderRadius.circular(4.r),
      //                             borderSide: BorderSide(
      //                               color: ColorUtility.color999999,
      //                             ),
      //                           ),
      //                           focusColor: Colors.white,
      //                         ),
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),

      //               SizedBox(
      //                 height: 25.h,
      //               ),
      //               StakePlanListView(),
      //               SizedBox(
      //                 height: 30.h,
      //               ),
      //               CustomButton(
      //                 buttonText: "Stake Now",
      //                 onTap: () {
      //                   if (!controller.formKey.currentState!.validate()) {}
      //                 },
      //               ),
      //             ]),
      //           ),
      //         ),
      //         SizedBox(
      //           height: 30.h,
      //         ),
      //         Container(
      //           width: getWidth(),
      //           padding: EdgeInsets.all(8.sp),
      //           decoration: BoxDecoration(
      //               border: Border(
      //             bottom: BorderSide(
      //               color: ColorUtility.color999999.withValues(alpha: 0.25),
      //               width: 1.0,
      //             ),
      //             top: BorderSide(
      //               color: ColorUtility.color999999.withValues(alpha: 0.25),
      //               width: 1.0,
      //             ),
      //           )),
      //           child: Text(
      //             "Transaction History",
      //             textAlign: TextAlign.center,
      //             style: StyleUtility.ts16white400SoroFBF8FF,
      //           ),
      //         ),
      //         ListView.builder(
      //           itemCount: 10,
      //           shrinkWrap: true,
      //           physics: NeverScrollableScrollPhysics(),
      //           // controller.vestingWalletHistoryList.length +
      //           //     (controller.hasMore.value ? 1 : 0),
      //           itemBuilder: (context, index) {
      //             // if (index ==
      //             //         controller.vestingWalletHistoryList.length &&
      //             //     controller.vestingWalletHistoryList.isNotEmpty) {
      //             //   return SizedBox(
      //             //       height: 200, child: circleProgressIndCustom());
      //             // }

      //             // var data = controller.vestingWalletHistoryList[index];
      //             return Container(
      //               margin: EdgeInsets.only(top: 20.0),
      //               decoration: BoxDecoration(
      //                 color: ColorUtility.color151515,
      //                 borderRadius: BorderRadius.circular(8.0),
      //               ),
      //               child: Column(
      //                 children: [
      //                   Container(
      //                     height: 24.h,
      //                     padding: EdgeInsets.symmetric(
      //                       horizontal: 8.w,
      //                     ),
      //                     alignment: Alignment.center,
      //                     decoration: BoxDecoration(
      //                         borderRadius: BorderRadius.only(
      //                           topRight: Radius.circular(8.w),
      //                           topLeft: Radius.circular(8.w),
      //                         ),
      //                         gradient: LinearGradient(
      //                             colors: ColorUtility.borderColor30opacity)),
      //                     // child: Row(
      //                     //   children: [
      //                     //     Text(
      //                     //         "Released MNT",
      //                     //         style: StyleUtility
      //                     //             .soraRegular999999TextStyle
      //                     //             .copyWith(
      //                     //                 fontSize: TextSizeUtility
      //                     //                     .textSize12.sp)),
      //                     //     Container()
      //                     //   ],
      //                     // ),
      //                   ),
      //                   Padding(
      //                     padding: EdgeInsets.all(8.w),
      //                     child: Row(
      //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                       children: [
      //                         Column(
      //                           crossAxisAlignment: CrossAxisAlignment.start,
      //                           children: [
      //                             Text(
      //                               "Amount",
      //                               style: StyleUtility
      //                                   .soraRegular999999TextStyle
      //                                   .copyWith(
      //                                       fontSize: TextSizeUtility
      //                                           .textSize10.sp),
      //                             ),
      //                             SizedBox(
      //                               height: 7.h,
      //                             ),
      //                             Text(
      //                               // "${data.amount ?? 0} MNT",
      //                               "10 MNT",
      //                               style: StyleUtility
      //                                   .soraRegular999999TextStyle
      //                                   .copyWith(
      //                                       color: ColorUtility.colorFBF8FF,
      //                                       fontSize: TextSizeUtility
      //                                           .textSize12.sp),
      //                             )
      //                           ],
      //                         ),
      //                         Column(
      //                           crossAxisAlignment: CrossAxisAlignment.start,
      //                           children: [
      //                             Text(
      //                               "Released Date",
      //                               style: StyleUtility
      //                                   .soraRegular999999TextStyle
      //                                   .copyWith(
      //                                       fontSize: TextSizeUtility
      //                                           .textSize10.sp),
      //                             ),
      //                             SizedBox(
      //                               height: 2.h,
      //                             ),
      //                             Text(
      //                               // data.releaseDate ?? "",
      //                               "10 March 2025",
      //                               style: StyleUtility
      //                                   .soraRegular2F3034TextStyle
      //                                   .copyWith(
      //                                       color: ColorUtility.colorFBF8FF,
      //                                       fontSize: TextSizeUtility
      //                                           .textSize12.sp),
      //                             ),
      //                           ],
      //                         ),
      //                         Column(
      //                           crossAxisAlignment: CrossAxisAlignment.start,
      //                           children: [
      //                             Text(
      //                               "Status",
      //                               style: StyleUtility
      //                                   .soraRegular999999TextStyle
      //                                   .copyWith(
      //                                       fontSize: TextSizeUtility
      //                                           .textSize12.sp),
      //                             ),
      //                             SizedBox(
      //                               height: 7.h,
      //                             ),
      //                             Text(
      //                               // data.status ?? "",
      //                               "Done",
      //                               style: StyleUtility
      //                                   .soraRegular2F3034TextStyle
      //                                   .copyWith(
      //                                       color: ColorUtility.colorFBF8FF,
      //                                       // color:
      //                                       //     ColorUtility.color20CA3B,
      //                                       fontSize: TextSizeUtility
      //                                           .textSize12.sp),
      //                             ),
      //                           ],
      //                         ),
      //                       ],
      //                     ),
      //                   ),
      //                 ],
      //               ),
      //             );
      //           },
      //         )
      //       ])),
      // )));

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Platform.isIOS
                  ? Container()
                  : SizedBox(
                      height: 45.h,
                      width: getWidth(),
                      child: Image.asset(ImageUtility.comingSoonImage),
                    ),
              SizedBox(height: 15.h),
              Text("Terms & Conditions : ",
                  style: StyleUtility.soraRegularFFFFFTextStyle
                      .copyWith(fontSize: 16.sp)),
              SizedBox(height: 15.h),
              Text(
                  "1. Users can stake funds from the Vesting Wallet to earn additional rewards based on the selected staking period.",
                  style: StyleUtility.soraRegularFFFFFTextStyle
                      .copyWith(fontSize: 16.sp)),
              SizedBox(height: 15.h),
              Text(
                  "2. Staking Plans & Rates  -  12 Months - 5% APR, 24 Months - 7% APR, and for 36 Months - 12% APR. ",
                  style: StyleUtility.soraRegularFFFFFTextStyle
                      .copyWith(fontSize: 16.sp)),
              SizedBox(height: 15.h),
              Text(
                  "3. To participate, users must stake at least the minimum amount set by the admin. ",
                  style: StyleUtility.soraRegularFFFFFTextStyle
                      .copyWith(fontSize: 16.sp)),
              SizedBox(height: 15.h),
              Text(
                  "4. Once the staking period ends, the original amount along with staking rewards amount will be transferred to the StepMint Wallet once claimed by the user.",
                  style: StyleUtility.soraRegularFFFFFTextStyle
                      .copyWith(fontSize: 16.sp)),
              SizedBox(height: 15.h),
              Text(
                  "5. If the user does not stake, the balance will remain locked in the Vesting Wallet for 365 days.",
                  style: StyleUtility.soraRegularFFFFFTextStyle
                      .copyWith(fontSize: 16.sp)),
            ],
          ),
        ),
      ),
    );
  }
}
