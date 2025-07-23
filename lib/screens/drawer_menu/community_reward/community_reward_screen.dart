// ignore_for_file: prefer_const_constructors, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:step_app/models/matching_bonus_model.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/community_reward/community_reward_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class CommunityRewardScreen extends StatefulWidget {
  const CommunityRewardScreen({super.key});

  @override
  State<CommunityRewardScreen> createState() => _CommunityRewardScreenState();
}

class _CommunityRewardScreenState extends State<CommunityRewardScreen> {
  final CommunityRewardController controller = Get.find();
  int isSelect = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.bgColor,
        appBar: appbarOnlyTitleCenter("Community Rewards",
            centerTitle: false, isBackBtnShow: true),
        body: SafeArea(
            child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      Column(
                        children: [
                          SizedBox(
                            height: 270.h,
                            child: Stack(children: [
                              Container(
                                alignment: Alignment.center,
                                child: Image.asset(
                                  ImageUtility.matchingBonus,
                                  width: MediaQuery.of(context).size.width,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              Positioned(
                                bottom: 0.0,
                                left: 110.w,
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10.sp, vertical: 8.h),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6.0),
                                      border: Border.all(
                                          color: ColorUtility.color595959,
                                          width: 0.5),
                                      gradient: LinearGradient(
                                          colors: ColorUtility
                                              .borderButtonColor10opacity)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Rank - ",
                                        style: StyleUtility
                                            .dmSasBoldFBFBFBTextStyle
                                            .copyWith(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w400),
                                      ),
                                      Obx(() => Text(
                                            controller.userRank.value
                                                .toString(),
                                            style: StyleUtility
                                                .dmSasBoldFBFBFBTextStyle
                                                .copyWith(
                                                    fontSize: 16.sp,
                                                    color: ColorUtility
                                                        .color56E3FF),
                                          ))
                                    ],
                                  ),
                                ),
                              ),
                            ]),
                          ),
                          Padding(
                            padding: EdgeInsets.all(16.w),
                            child: Container(
                              padding: EdgeInsets.only(
                                  left: 5.0,
                                  top: 10.0,
                                  right: 5.0,
                                  bottom: 10.0),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.0),
                                  gradient: LinearGradient(
                                      colors: ColorUtility.borderButtonColor)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Obx(
                                    () => communityRewardCommonContainerlist(
                                      "Team Size :",
                                      controller.teamSize.value.toString(),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Obx(
                                    () => communityRewardCommonContainerlist(
                                      "Team Purchase :",
                                      deviceTypeIsIos()
                                          ? controller.teamPurchase.value
                                          : "\$${controller.teamPurchase.value}",
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Obx(
                                    () => communityRewardCommonContainerlist(
                                      "Total Income : ",
                                      deviceTypeIsIos()
                                          ? "${controller.teamIncome.value} "
                                          : "\$${controller.teamIncome.value}",
                                    ),
                                  ),
                                  Obx(
                                    () => !controller.isFreeSignup.value
                                        ? Container(
                                            margin: EdgeInsets.only(top: 10.h),
                                            child: Container(
                                              height: 40,
                                              padding: EdgeInsets.all(8.w),
                                              decoration: BoxDecoration(
                                                  gradient: LinearGradient(
                                                      colors: ColorUtility
                                                          .borderButtonColor10opacity),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.0),
                                                  border: Border.all(
                                                      color: ColorUtility
                                                          .colorFFFFF
                                                          .withValues(
                                                              alpha: 0.50),
                                                      width: 0.5)),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "Business Validity : ",
                                                    style: StyleUtility
                                                        .soraRegularWhiteTextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorE8E8E8,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                  Obx(() => Text(
                                                        controller
                                                            .businessValidity
                                                            .value,
                                                        style: StyleUtility
                                                            .soraRegularWhiteTextStyle
                                                            .copyWith(
                                                                color: ColorUtility
                                                                    .colorE8E8E8,
                                                                fontSize:
                                                                    TextSizeUtility
                                                                        .textSize14
                                                                        .sp),
                                                      ))
                                                ],
                                              ),
                                            ),
                                          )
                                        : SizedBox(),
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Note : ",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                color: ColorUtility.colorE8E8E8,
                                                fontSize: TextSizeUtility
                                                    .textSize14.sp),
                                      ),
                                      Expanded(
                                          child: Obx(() => Text(
                                                controller
                                                    .communityMessage.value,
                                                style: StyleUtility
                                                    .soraRegularWhiteTextStyle
                                                    .copyWith(
                                                        color: ColorUtility
                                                            .colorE8E8E8,
                                                        fontSize:
                                                            TextSizeUtility
                                                                .textSize14.sp),
                                              )))
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // SizedBox(
                          //   height: 24.h,
                          // ),
                          Padding(
                            padding: EdgeInsets.all(16.w),
                            child: Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isSelect = 1;
                                      });
                                    },
                                    child: Container(
                                      height: 32,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                        gradient: isSelect == 1
                                            ? gradient
                                            : disableGradient,
                                      ),
                                      child: Text(
                                        "Team List",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                fontSize: 12.6.sp,
                                                fontWeight: FontWeight.w600,
                                                color: isSelect == 1
                                                    ? ColorUtility.whiteColor
                                                    : ColorUtility.colorDBDBDB
                                                        .withValues(
                                                            alpha:
                                                                0.9)), // Non-selected text style
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 8.w,
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isSelect = 2;
                                      });
                                    },
                                    child: Container(
                                      height: 32,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                        gradient: isSelect == 2
                                            ? gradient
                                            : disableGradient,
                                      ),
                                      child: Text(
                                        "Nodes",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                fontSize: 12.6.sp,
                                                fontWeight: FontWeight.w600,
                                                color: isSelect == 2
                                                    ? ColorUtility.whiteColor
                                                    : ColorUtility.colorDBDBDB
                                                        .withValues(
                                                            alpha: 0.9)),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 8.w,
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isSelect = 3;
                                      });
                                    },
                                    child: Container(
                                      height: 32,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                        gradient: isSelect == 3
                                            ? gradient
                                            : disableGradient,
                                      ),
                                      child: Text(
                                        "Bonus History",

                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                fontSize: 12.6.sp,
                                                fontWeight: FontWeight.w600,
                                                color: isSelect == 3
                                                    ? ColorUtility.whiteColor
                                                    : ColorUtility.colorDBDBDB
                                                        .withValues(
                                                            alpha:
                                                                0.9)), // Non-selected text style
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(16.w),
                            child: Obx(() => controller.isLoading.value
                                ? circleProgressIndCustom()
                                : isSelect == 1
                                    ? controller.teamList.isEmpty
                                        ? noDataFound(topPadding: 20.h)
                                        : teamList(controller.teamList)
                                    : isSelect == 2
                                        ? controller.nodeList.isEmpty
                                            ? noDataFound(topPadding: 20.h)
                                            : nodes(controller.nodeList)
                                        : isSelect == 3
                                            ? controller
                                                    .bonusHistoryList.isEmpty
                                                ? noDataFound(topPadding: 20.h)
                                                : bonusHistory(
                                                    controller.bonusHistoryList)
                                            : Container()),
                          )
                        ],
                      )
                    ]))));
  }
}

Widget communityRewardCommonContainerlist(titleText, valueText) {
  return Container(
    height: 40,
    padding: EdgeInsets.all(8.w),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.0),
        gradient:
            LinearGradient(colors: ColorUtility.borderButtonColor10opacity),
        border: Border.all(
            color: ColorUtility.colorFFFFF.withValues(alpha: 0.50),
            width: 0.5)),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          titleText,
          style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
              color: ColorUtility.colorE8E8E8,
              fontSize: TextSizeUtility.textSize14.sp),
        ),
        Text(
          valueText,
          style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
              color: titleText == "Rank :"
                  ? ColorUtility.color56E3FF
                  : ColorUtility.colorE8E8E8,
              fontSize: TextSizeUtility.textSize14.sp),
        )
      ],
    ),
  );
}

Widget teamList(List<MatchingBonusTeamModel> dataList) {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: dataList.length,
    itemBuilder: (context, index) {
      MatchingBonusTeamModel data = dataList[index];
      return Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
            color: ColorUtility.color050505.withValues(alpha: 0.10),
            border: Border.all(color: ColorUtility.color999999, width: 0.5),
            borderRadius: BorderRadius.circular(12.0),
            gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.h),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12.w),
                      topRight: Radius.circular(12.w)),
                  color: ColorUtility.color5383D2.withValues(alpha: 0.20)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Joining Date",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.color999999,
                        fontSize: TextSizeUtility.textSize12.sp),
                  ),
                  Text(
                    data.createdAt,
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize14.sp),
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Column(
                children: [
                  emailTextValueRowWidget(
                    "Email",
                    data.email,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  emailTextValueRowWidget("Referred By", data.referredBy),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Purchase Amount",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.color999999,
                            fontSize: TextSizeUtility.textSize12.sp),
                      ),
                      Text(
                        "\$${data.userPurchase}",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            // color: ColorUtility.colorFBF8FF,
                            color: ColorUtility.color20BF55,
                            fontSize: TextSizeUtility.textSize14.sp),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

Widget nodes(List<MatchingBonusNodeModel> dataList) {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: dataList.length,
    itemBuilder: (context, index) {
      MatchingBonusNodeModel data = dataList[index];
      return Column(
        children: [
          InkWell(
            onTap: data.remainingBalance > 0
                ? () {
                    Routes.businessExpiryScreen(data);
                  }
                : null,
            child: Container(
              // height: 168,
              decoration: BoxDecoration(
                color: ColorUtility.color050505.withValues(alpha: 0.10),
                border: data.remainingBalance > 0
                    ? const GradientBoxBorder(
                        gradient: LinearGradient(
                            colors: ColorUtility.blueGradientColor),
                        width: 1,
                      )
                    : Border.all(color: ColorUtility.color999999, width: 0.5),
                //   border: Border.all(color: data.remainingBalance > 0 ?
                //   ColorUtility.colorF00EFB.withValues(alpha: 0.7) : Colors.white .withValues(alpha:0.2)),
                borderRadius: BorderRadius.circular(12.0),
                // gradient:
                //     LinearGradient(colors: ColorUtility.borderButtonColor)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12.w),
                            topRight: Radius.circular(12.w)),
                        color:
                            ColorUtility.color5383D2.withValues(alpha: 0.20)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Joining Date",
                          style: StyleUtility.soraRegular2F3034TextStyle
                              .copyWith(
                                  color: ColorUtility.color999999,
                                  fontSize: TextSizeUtility.textSize12.sp),
                        ),
                        Text(
                          data.createdAt,
                          style: StyleUtility.soraRegular2F3034TextStyle
                              .copyWith(
                                  color: ColorUtility.colorFBF8FF,
                                  fontSize: TextSizeUtility.textSize14.sp),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Email",
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                      color: ColorUtility.color999999,
                                      fontSize: TextSizeUtility.textSize12.sp),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Expanded(
                              child: Text(
                                data.email,
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.colorFBF8FF,
                                        fontSize:
                                            TextSizeUtility.textSize14.sp),
                                textAlign: TextAlign.end,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Address",
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                      color: ColorUtility.color999999,
                                      fontSize: TextSizeUtility.textSize12.sp),
                            ),
                            Row(
                              children: [
                                Text(
                                  getFormattedText(data.bnbAddress),
                                  // data.bnbAddress,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize14.sp),
                                ),
                                GestureDetector(
                                    onTap: () async {
                                      await Clipboard.setData(
                                          ClipboardData(text: data.bnbAddress));
                                      // showToast("Copied ${data.bnbAddress}",
                                      //     color: Colors.green);
                                      AppNotifier.showSuccessSnackBar(
                                          message:
                                              "${AppStrings.toastCopied} ${data.bnbAddress}");
                                      // copied successfully
                                    },
                                    child: Icon(
                                      Icons.copy,
                                      size: 20,
                                      color: ColorUtility.colorFFFFF,
                                    ))
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Total Business",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.color999999,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp),
                                  ),
                                  Text(
                                    deviceTypeIsIos()
                                        ? "${data.totalBusiness}"
                                        : "\$${data.totalBusiness}",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.colorFBF8FF,
                                            fontSize:
                                                TextSizeUtility.textSize14.sp),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "Remaining Amount",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.color999999,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp),
                                  ),
                                  Text(
                                    deviceTypeIsIos()
                                        ? "${data.remainingBalance}"
                                        : "\$${data.remainingBalance}",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            // color: ColorUtility.colorFBF8FF,s
                                            color: ColorUtility.color20BF55,
                                            fontSize:
                                                TextSizeUtility.textSize14.sp),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            height: 15.h,
          )
        ],
      );
    },
  );
}

Widget bonusHistory(List<MatchingBonusHistoryModel> dataList) {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: dataList.length,
    itemBuilder: (context, index) {
      MatchingBonusHistoryModel data = dataList[index];
      return Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: ColorUtility.color050505.withValues(alpha: 0.10),
          border: Border.all(color: ColorUtility.color999999, width: 0.5),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.h),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12.w),
                      topRight: Radius.circular(12.w)),
                  color: ColorUtility.color5383D2.withValues(alpha: 0.20)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    data.bonusType == 2 ? "Date" : "Joining Date",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.color999999,
                        fontSize: TextSizeUtility.textSize12.sp),
                  ),
                  Text(
                    data.datetime,
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize14.sp),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.w),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      data.bonusType == 2
                          ? Expanded(
                            child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Rank Achieved",
                                    style: StyleUtility.soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.color999999,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp),
                                  ),
                                  Text(
                                    data.uniqueid ?? "",
                                    style: StyleUtility.soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.colorFBF8FF,
                                            fontSize:
                                                TextSizeUtility.textSize14.sp),
                                  ),
                                ],
                              ),
                          )
                          :
                          // data.bonusType == 2 ? "Rank Achieved" :
                          Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "NFT ID",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                                Text(
                                  data.uniqueid ?? "",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize14.sp),
                                ),
                              ],
                            ),
                      data.bonusType == 2
                          ? Container()
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "Community Rewards Percent",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize12.sp),
                                ),
                                Text(
                                  "${data.referralPercent}%",
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize14.sp),
                                ),
                              ],
                            )
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Amount",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.color999999,
                            fontSize: TextSizeUtility.textSize12.sp),
                      ),
                      Text(
                        deviceTypeIsIos()
                            ? "${data.usdAmount}~${data.amount}MNT"
                            : "\$${data.usdAmount}~${data.amount}MNT",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.color20BF55,
                            fontSize: TextSizeUtility.textSize14.sp),
                      ),
                    ],
                  ),
                  data.bonusType == 2
                      ? Container()
                      : SizedBox(
                          height: 10.h,
                        ),
                  data.bonusType == 2
                      ? Container()
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Email",
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                      color: ColorUtility.color999999,
                                      fontSize: TextSizeUtility.textSize12.sp),
                            ),
                            SizedBox(
                              width: 20.w,
                            ),
                            Expanded(
                              child: Text(
                                data.user,
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.colorFBF8FF,
                                        fontSize:
                                            TextSizeUtility.textSize14.sp),
                                textAlign: TextAlign.right,
                              ),
                            ),
                          ],
                        ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Bonus type",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.color999999,
                            fontSize: TextSizeUtility.textSize12.sp),
                      ),
                      SizedBox(
                        width: 20.w,
                      ),
                      Expanded(
                        child: Text(
                          // data.bonusType == 1 ? "NFT" : "Rank Reward",
                          data.bonusName,
                          style: StyleUtility.soraRegular2F3034TextStyle
                              .copyWith(
                                  color: ColorUtility.colorFBF8FF,
                                  fontSize: TextSizeUtility.textSize14.sp),
                          textAlign: TextAlign.right,
                        ),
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
  );
}
