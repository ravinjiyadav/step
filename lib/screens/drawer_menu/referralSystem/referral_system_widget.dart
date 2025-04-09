// ignore_for_file: prefer_const_constructors

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/referral_hisory_model.dart';
import 'package:step_app/screens/drawer_menu/referralSystem/referral_system_controller.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

Widget rowGradientContainer() {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(
            width: 10.w,
          ),
          StepCircle(
            number: '1',
          ),
          Expanded(
              child: DottedLine(
                  dashLength: 6,
                  dashGapLength: 4,
                  lineThickness: 1,
                  dashColor: ColorUtility.color56E3FF)),
          StepCircle(
            number: '2',
          ),
          Expanded(
              child: DottedLine(
                  dashLength: 6,
                  dashGapLength: 4,
                  lineThickness: 1,
                  dashColor: ColorUtility.color56E3FF)),
          StepCircle(number: '3', isLast: true),
          SizedBox(
            width: 10.w,
          ),
        ],
      ),
      SizedBox(height: 8.h),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text("Refer Your\nFriends",
              textAlign: TextAlign.center,
              style: StyleUtility.soraRegularFBF8FFTextStyle
                  .copyWith(fontSize: 14.sp)),
          SizedBox(width: 40.w),
          Text("They Purchase\nPlan",
              textAlign: TextAlign.center,
              style: StyleUtility.soraRegularFBF8FFTextStyle
                  .copyWith(fontSize: 14.sp)),
          SizedBox(width: 40.w),
          Text("You Start\nEarning",
              textAlign: TextAlign.center,
              style: StyleUtility.soraRegularFBF8FFTextStyle
                  .copyWith(fontSize: 14.sp)),
        ],
      ),
    ],
  );
}

class StepCircle extends StatelessWidget {
  final String number;
  final bool isLast;

  StepCircle({super.key, required this.number, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(9.w),
      decoration: BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color: ColorUtility.color56E3FF.withValues(alpha: 0.40),
          )),
      child: Text(
        number,
        style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(fontSize: 16.sp),
      ),
    );
  }
}

//  referall code link field
Widget referralLinkWidget(ReferralSystemController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Referral Link",
        style: StyleUtility.headerTextStyle
            .copyWith(fontSize: TextSizeUtility.textSize14.sp),
      ),
      sizedboxheight(10),
      Container(
        // height: 48,
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.0),
            border: Border.all(color: Colors.white, width: 0.25)),
        child: Row(
          children: [
            Obx(
              () => Expanded(
                  child: Text(
                controller.referralLink.value,
                style: StyleUtility.soraBoldE8E8E8TextStyle
                    .copyWith(fontSize: TextSizeUtility.textSize11.sp),
              )),
            ),
            InkWell(
              onTap: () {
                Clipboard.setData(
                    ClipboardData(text: controller.referralLink.value));

                AppNotifier.showSuccessSnackBar(
                    message: AppStrings.toastCopied);
              },
              child: Container(
                height: 32,
                width: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    gradient:
                        LinearGradient(colors: ColorUtility.blueGradientColor)),
                child: SizedBox(
                    height: 16.h,
                    width: 16.w,
                    child: Image.asset(ImageUtility.copy)),
              ),
            )
          ],
        ),
      ),
    ],
  );
}

//  referall code link field
Widget referralCodeWidget(ReferralSystemController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Referral Code",
        style: StyleUtility.headerTextStyle
            .copyWith(fontSize: TextSizeUtility.textSize14.sp),
      ),
      sizedboxheight(10),
      Container(
        // height: 48,
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.0),
            border: Border.all(color: Colors.white, width: 0.25)),
        child: Row(
          children: [
            Obx(
              () => Expanded(
                  child: Text(
                controller.referralCode.value,
                style: StyleUtility.soraBoldE8E8E8TextStyle
                    .copyWith(fontSize: TextSizeUtility.textSize11.sp),
              )),
            ),
            InkWell(
              onTap: () {
                Clipboard.setData(
                    ClipboardData(text: controller.referralCode.value));

                // showToast("Copied", color: Colors.green);
                AppNotifier.showSuccessSnackBar(
                    message: AppStrings.toastCopied);
              },
              child: Container(
                height: 32,
                width: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    gradient:
                        LinearGradient(colors: ColorUtility.blueGradientColor)),
                child: SizedBox(
                    height: 16.h,
                    width: 16.w,
                    child: Image.asset(ImageUtility.copy)),
              ),
            )
          ],
        ),
      ),
    ],
  );
}

// title value details container
Widget detailsContainerReferral(ReferralSystemController controller) {
  final UserController userController = Get.find();
  return Container(
    // height: 200,
    padding: EdgeInsets.all(8.w),
    decoration: BoxDecoration(
      color: ColorUtility.color252525.withValues(alpha: 0.50),
      borderRadius: BorderRadius.circular(8.0),
      // gradient:
      //     LinearGradient(colors: ColorUtility.borderButtonColor20opacity)
    ),
    child: Obx(() => Column(
          children: [
            sizedboxheight(5.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text(
                  "Direct Refers",
                  style: StyleUtility.headerTextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize14.sp,
                      color: ColorUtility.colorD0D0D0),
                )),
                Text(
                  controller.directRefers.value,
                  style: StyleUtility.headerTextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize14.sp,
                      color: ColorUtility.colorD0D0D0),
                )
              ],
            ),
            sizedboxheight(12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text(
                  "Total Income",
                  style: StyleUtility.headerTextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize14.sp,
                      color: ColorUtility.colorD0D0D0),
                )),
                Text(
                  deviceTypeIsIos()
                      ? "${controller.teamIncome.value}"
                      : "\$${controller.teamIncome.value}",
                  style: StyleUtility.headerTextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize14.sp,
                      color: ColorUtility.colorD0D0D0),
                )
              ],
            ),
            sizedboxheight(12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: Text(
                    "Email",
                    style: StyleUtility.headerTextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize14.sp,
                        color: ColorUtility.colorD0D0D0),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    userController.userData.value.email,
                    textAlign: TextAlign.end,
                    style: StyleUtility.headerTextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize14.sp,
                        color: ColorUtility.colorD0D0D0),
                  ),
                )
              ],
            ),
            // sizedboxheight(12),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Expanded(
            //         child: Text(
            //       "Rank",
            //       style: StyleUtility.headerTextStyle.copyWith(
            //           fontSize: TextSizeUtility.textSize14.sp,
            //           color: ColorUtility.colorD0D0D0),
            //     )),
            //     Text(
            //       controller.getReferralRank(),
            //       style: StyleUtility.headerTextStyle.copyWith(
            //           fontSize: TextSizeUtility.textSize14.sp,
            //           color: ColorUtility.colorD0D0D0),
            //     )
            //   ],
            // ),
            sizedboxheight(5)
          ],
        )),
  );
}

// tab create

Widget tabRowReferral(ReferralSystemController controller) {
  return Row(
    children: [
      Expanded(
        child: GestureDetector(
          onTap: () {
            controller.tabSelectedIndex.value = 0;
          },
          child: Container(
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.0),
              gradient: controller.tabSelectedIndex.value == 0
                  ? gradient
                  : disableGradient,
              // color: controller.tabSelectedIndex.value == 0
              //     ? ColorUtility.colorFBF8FF // Selected color
              //     : ColorUtility.color999999
              //          .withValues(alpha:0.10), // Non-selected color
            ),
            child: Text(
              "History",
              style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: controller.tabSelectedIndex.value == 0
                      ? ColorUtility.whiteColor
                      : ColorUtility.colorDBDBDB
                          .withValues(alpha: 0.9)), // Non-selected text style
            ),
          ),
        ),
      ),
      SizedBox(
        width: 10.w,
      ),
      Expanded(
        child: GestureDetector(
          onTap: () {
            controller.tabSelectedIndex.value = 1;
          },
          child: Container(
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.0),
                gradient: controller.tabSelectedIndex.value == 1
                    ? gradient
                    : disableGradient,
                // color: controller.tabSelectedIndex.value == 1
                //     ? ColorUtility.colorFBF8FF // Selected color
                //     : ColorUtility.color999999
                //          .withValues(alpha:0.10), // Non-selected color
              ),
              child: Text(
                "Referral User List",
                style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: controller.tabSelectedIndex.value == 1
                        ? ColorUtility.whiteColor
                        : ColorUtility.colorDBDBDB.withValues(alpha: 0.9)),
              )),
        ),
      ),
    ],
  );
}

// tab view  history
Widget tabViewReferralHistoryWidget(List<ReferralHistoryModel> dataList) {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: dataList.length,
    itemBuilder: (context, index) {
      ReferralHistoryModel data = dataList[index];
      return Container(
        // padding: EdgeInsets.all(8.0),
        margin: EdgeInsets.only(top: 20.0),
        decoration: BoxDecoration(
          border: Border.all(color: ColorUtility.color999999, width: 0.5),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
              decoration: BoxDecoration(
                  color: ColorUtility.color5383D2.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(12.w),
                      topLeft: Radius.circular(12.w))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Purchase Date",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.color999999,
                        fontSize: TextSizeUtility.textSize12.sp),
                  ),
                  SizedBox(
                    width: 7.w,
                  ),
                  Text(
                    data.datetime,
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize12.sp),
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.w),
              child: Column(
                children: [
                  SizedBox(
                    height: 7.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Name",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          SizedBox(
                            height: 7.h,
                          ),
                          Text(
                            data.name,
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.colorFBF8FF,
                                    fontSize: TextSizeUtility.textSize14.sp),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Referral Percentage",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          SizedBox(
                            height: 7.h,
                          ),
                          Text(
                            "${data.referralPercent}%",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.colorFBF8FF,
                                    fontSize: TextSizeUtility.textSize14.sp),
                          ),
                        ],
                      )
                    ],
                  ),
                  SizedBox(
                    height: 7.h,
                  ),
                  // Divider(
                  //   color: ColorUtility.color999999.withValues(alpha: 0.20),
                  // ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Amount",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          SizedBox(
                            height: 7.h,
                          ),
                          Text(
                            "${data.amount} MNT",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color:  ColorUtility
                                                          .color20BF55,
                                    fontSize: TextSizeUtility.textSize14.sp),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 7.h,
                  ),
                  // Divider(
                  //   color: ColorUtility.color999999.withValues(alpha: 0.20),
                  // ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "From",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          SizedBox(
                            height: 7.h,
                          ),
                          Text(
                            data.user,
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.colorFBF8FF,
                                    fontSize: TextSizeUtility.textSize14.sp),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          Text(
                            "",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.colorFBF8FF,
                                    fontSize: TextSizeUtility.textSize14.sp),
                          ),
                        ],
                      )
                    ],
                  ),
                  SizedBox(
                    height: 7.h,
                  ),
                  // Divider(
                  //   color: ColorUtility.color999999.withValues(alpha: 0.20),
                  // )
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

// tab view  referral user
Widget tabViewReferralUserWidget(List<ReferralUserModel> dataList) {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: dataList.length,
    itemBuilder: (context, index) {
      ReferralUserModel data = dataList[index];
      return Container(
        // padding: EdgeInsets.all(8.0),
        margin: EdgeInsets.only(top: 20.0),
        decoration: BoxDecoration(
          color: ColorUtility.color050505.withValues(alpha: 0.10),
          border: Border.all(color: ColorUtility.color999999, width: 0.5),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
              decoration: BoxDecoration(
                  color: ColorUtility.color5383D2.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(12.w),
                      topLeft: Radius.circular(12.w))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Joining Date",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.color999999,
                        fontSize: TextSizeUtility.textSize12.sp),
                  ),
                  SizedBox(
                    width: 7.w,
                  ),
                  Text(
                    data.joiningDate,
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize12.sp),
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 7.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            "Package Count",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          SizedBox(
                            height: 7.h,
                          ),
                          Text(
                            data.packageCount,
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.colorFBF8FF,
                                    fontSize: TextSizeUtility.textSize14.sp),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Package Amount",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          SizedBox(
                            height: 7.h,
                          ),
                          Text(
                            data.purchaseAmount,
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.colorFBF8FF,
                                    fontSize: TextSizeUtility.textSize14.sp),
                          ),
                        ],
                      )
                    ],
                  ),
                  SizedBox(
                    height: 7.h,
                  ),
                  // Divider(
                  //   color: ColorUtility.color999999.withValues(alpha: 0.20),
                  // ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Email",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.color999999,
                            fontSize: TextSizeUtility.textSize12.sp),
                      ),
                      SizedBox(
                        height: 7.h,
                      ),
                      Text(
                        data.email,
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.colorFBF8FF,
                            fontSize: TextSizeUtility.textSize14.sp),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 7.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Address",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          SizedBox(
                            height: 7.h,
                          ),
                          textValueOnlyForAddressCopyIconWidget(data.bnbAddress)
                          // Text(
                          //   data.bnbAddress,
                          //   style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          //       color: ColorUtility.colorFBF8FF,
                          //       fontSize: TextSizeUtility.textSize12.sp),
                          // ),
                        ],
                      ),
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.end,
                      //   children: [
                      //     Text(
                      //       "Joining Date",
                      //       style: StyleUtility.soraRegular2F3034TextStyle
                      //           .copyWith(
                      //               color: ColorUtility.color999999,
                      //               fontSize: TextSizeUtility.textSize12.sp),
                      //     ),
                      //     SizedBox(
                      //       height: 7.h,
                      //     ),
                      //     Text(
                      //       data.joiningDate,
                      //       style: StyleUtility.soraRegular2F3034TextStyle
                      //           .copyWith(
                      //               color: ColorUtility.colorFBF8FF,
                      //               fontSize: TextSizeUtility.textSize14.sp),
                      //     ),
                      //   ],
                      // )
                    ],
                  ),
                ],
              ),
            ),

            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.end,
            //   children: [
            //     Text(
            //       "",
            //       style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
            //           color: ColorUtility.color999999,
            //           fontSize: TextSizeUtility.textSize12.sp),
            //     ),
            //     Text(
            //       "",
            //       style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
            //           color: ColorUtility.colorFBF8FF,
            //           fontSize: TextSizeUtility.textSize14.sp),
            //     ),
            //   ],
            // ),
            // Divider(
            //   color: ColorUtility.color999999.withValues(alpha: 0.20),
            // )
          ],
        ),
      );
    },
  );
}
