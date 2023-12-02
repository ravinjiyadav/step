// ignore_for_file: prefer_const_constructors, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/matching_bonus_model.dart';
import 'package:step_app/screens/bottomNavigation/settings/matching_bonus/matching_bonous_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/snakbar_toast.dart';

class MatchingBonusScreen extends StatefulWidget {
  const MatchingBonusScreen({super.key});

  @override
  State<MatchingBonusScreen> createState() => _MatchingBonusScreenState();
}

class _MatchingBonusScreenState extends State<MatchingBonusScreen> {
  final MatchingBonusController controller = Get.find();
  int isSelect = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.bgColor,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: ColorUtility.whiteColor),
          elevation: 0,
          backgroundColor: ColorUtility.bgColor,
          centerTitle: false,
          title: Text(
            'Matching Bonus',
            style: StyleUtility.headerTextStyle
                .copyWith(fontSize: TextSizeUtility.textSize16.sp),
          ),
        ),
        body: SafeArea(
            child: SingleChildScrollView(
                child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 10.h,
                          ),
                          Container(
                            alignment: Alignment.center,
                            child: Image.asset(ImageUtility.matchingBonus,
                                width: MediaQuery.of(context).size.width),
                          ),
                          SizedBox(
                            height: 24.h,
                          ),
                          Container(
                            height: 175,
                            padding: EdgeInsets.only(
                                left: 5.0, top: 8.0, right: 5.0, bottom: 8.0),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                gradient: LinearGradient(
                                    colors: ColorUtility.borderButtonColor)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: 40,
                                  padding: EdgeInsets.all(8.0),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.0),
                                      border: Border.all(
                                          color: ColorUtility.colorFFFFF
                                              .withOpacity(0.50),
                                          width: 0.5)),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Team Size :",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                color: ColorUtility.colorE8E8E8,
                                                fontSize: TextSizeUtility
                                                    .textSize14.sp),
                                      ),
                                      Obx(() => Text(
                                            controller.teamSize.value
                                                .toString(),
                                            style: StyleUtility
                                                .soraRegularWhiteTextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .colorE8E8E8,
                                                    fontSize: TextSizeUtility
                                                        .textSize14.sp),
                                          ))
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 40,
                                  padding: EdgeInsets.all(8.0),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.0),
                                      border: Border.all(
                                          color: ColorUtility.colorFFFFF
                                              .withOpacity(0.50),
                                          width: 0.5)),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Team Purchase :",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                color: ColorUtility.colorE8E8E8,
                                                fontSize: TextSizeUtility
                                                    .textSize14.sp),
                                      ),
                                      Obx(() => Text(
                                            "\$${controller.teamPurchase.value}",
                                            style: StyleUtility
                                                .soraRegularWhiteTextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .colorE8E8E8,
                                                    fontSize: TextSizeUtility
                                                        .textSize14.sp),
                                          ))
                                    ],
                                  ),
                                ),
                                Container(
                                  height: 40,
                                  padding: EdgeInsets.all(8.0),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.0),
                                      border: Border.all(
                                          color: ColorUtility.colorFFFFF
                                              .withOpacity(0.50),
                                          width: 0.5)),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Total Income :",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                color: ColorUtility.colorE8E8E8,
                                                fontSize: TextSizeUtility
                                                    .textSize14.sp),
                                      ),
                                      Obx(() => Text(
                                            "\$${controller.teamIncome.value}",
                                            style: StyleUtility
                                                .soraRegularWhiteTextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .colorE8E8E8,
                                                    fontSize: TextSizeUtility
                                                        .textSize14.sp),
                                          ))
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 24.h,
                          ),
                          Row(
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
                                      borderRadius: BorderRadius.circular(4.0),
                                      color: isSelect == 1
                                          ? ColorUtility
                                              .colorFBF8FF // Selected color
                                          : ColorUtility.color999999
                                              .withOpacity(
                                                  0.10), // Non-selected color
                                    ),
                                    child: Text(
                                      "Team List",
                                      style: isSelect == 1
                                          ? StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                  color: ColorUtility
                                                      .color0D0D0E) // Selected text style
                                          : StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                  color: ColorUtility
                                                      .colorDBDBDB), // Non-selected text style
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
                                    setState(() {
                                      isSelect = 2;
                                      print("isSelect $isSelect");
                                    });
                                  },
                                  child: Container(
                                    height: 32,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.0),
                                      color: isSelect == 2
                                          ? ColorUtility
                                              .colorFBF8FF // Selected color
                                          : ColorUtility.color999999
                                              .withOpacity(
                                                  0.10), // Non-selected color
                                    ),
                                    child: Text(
                                      "Nodes",
                                      style: isSelect == 2
                                          ? StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                  color: ColorUtility
                                                      .color0D0D0E) // Selected text style
                                          : StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                  color: ColorUtility
                                                      .colorDBDBDB), // Non-selected text style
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
                                    setState(() {
                                      isSelect = 3;
                                      print("isSelect $isSelect");
                                    });
                                  },
                                  child: Container(
                                    height: 32,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.0),
                                      color: isSelect == 3
                                          ? ColorUtility
                                              .colorFBF8FF // Selected color
                                          : ColorUtility.color999999
                                              .withOpacity(
                                                  0.10), // Non-selected color
                                    ),
                                    child: Text(
                                      "Bonus History",
                                      style: isSelect == 3
                                          ? StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                  color: ColorUtility
                                                      .color0D0D0E) // Selected text style
                                          : StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                  color: ColorUtility
                                                      .colorDBDBDB), // Non-selected text style
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Obx(() => controller.isLoading.value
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
                                          ? controller.bonusHistoryList.isEmpty
                                              ? noDataFound(topPadding: 20.h)
                                              : bonusHistory(
                                                  controller.bonusHistoryList)
                                          : Container())
                        ])))));
  }
}

Widget teamList(List<MatchingBonusTeamModel> dataList) {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: dataList.length,
    itemBuilder: (context, index) {
      MatchingBonusTeamModel data = dataList[index];
      return Container(
        // height: 120,
        padding: EdgeInsets.all(10.0),
        margin: EdgeInsets.only(top: 20.0),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.white.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(8.0),
            gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Email",
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.color999999,
                      fontSize: TextSizeUtility.textSize12.sp),
                ),
                Text(
                  data.email,
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize14.sp),
                ),

                // Expanded(
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Text(
                //         "Email",
                //         style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                //             color: ColorUtility.color999999,
                //             fontSize: TextSizeUtility.textSize12.sp),
                //       ),
                //       Text(
                //         data.email,
                //         style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                //             color: ColorUtility.colorFBF8FF,
                //             fontSize: TextSizeUtility.textSize14.sp),
                //       ),
                //     ],
                //   ),
                // ),
                // sizedboxWidth(10),
                // Expanded(
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.end,
                //     children: [
                //       Text(
                //         "Referred By",
                //         style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                //             color: ColorUtility.color999999,
                //             fontSize: TextSizeUtility.textSize12.sp),
                //       ),
                //       Text(
                //         data.referredBy,
                //         style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                //             color: ColorUtility.colorFBF8FF,
                //             fontSize: TextSizeUtility.textSize14.sp),
                //       ),
                //     ],
                //   ),
                // )
              ],
            ),
            Divider(
              color: ColorUtility.color999999.withOpacity(0.20),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Referred By",
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.color999999,
                      fontSize: TextSizeUtility.textSize12.sp),
                ),
                Text(
                  data.referredBy,
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize14.sp),
                ),
              ],
            ),
            Divider(
              color: ColorUtility.color999999.withOpacity(0.20),
            ),
            Row(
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
      return Container(
        // height: 168,
        padding: EdgeInsets.all(8.0),
        margin: EdgeInsets.only(top: 20.0),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.white.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(8.0),
            gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Email",
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.color999999,
                      fontSize: TextSizeUtility.textSize12.sp),
                ),
                Text(
                  data.email,
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize14.sp),
                ),
              ],
            ),
            Divider(
              color: ColorUtility.color999999.withOpacity(0.20),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Address",
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.color999999,
                      fontSize: TextSizeUtility.textSize12.sp),
                ),
                Row(
                  children: [
                    Text(
                      getFormattedText(data.bnbAddress),
                      // data.bnbAddress,
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.colorFBF8FF,
                          fontSize: TextSizeUtility.textSize14.sp),
                    ),
                    GestureDetector(
                        onTap: () async {
                          await Clipboard.setData(
                              ClipboardData(text: data.bnbAddress ?? ""));
                          showToast("Copied ${data.bnbAddress}",
                              color: Colors.green);
                          // copied successfully
                        },
                        child: Container(
                          child: Icon(
                            Icons.copy,
                            size: 20,
                            color: ColorUtility.colorFFFFF,
                          ),
                        ))
                  ],
                ),
              ],
            ),
            Divider(
              color: ColorUtility.color999999.withOpacity(0.20),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total Bussiness",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.color999999,
                            fontSize: TextSizeUtility.textSize12.sp),
                      ),
                      Text(
                        "\$${data.totalBusiness}",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.colorFBF8FF,
                            fontSize: TextSizeUtility.textSize14.sp),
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
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.color999999,
                            fontSize: TextSizeUtility.textSize12.sp),
                      ),
                      Text(
                        "\$${data.remainingBalance}",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.colorFBF8FF,
                            fontSize: TextSizeUtility.textSize14.sp),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Divider(
              color: ColorUtility.color999999.withOpacity(0.20),
            ),
            Row(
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
            )
          ],
        ),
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
        // height: 168,
        padding: EdgeInsets.all(8.0),
        margin: EdgeInsets.only(top: 20.0),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.white.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(8.0),
            gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Name",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      data.name,
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.colorFBF8FF,
                          fontSize: TextSizeUtility.textSize14.sp),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Matching Bonus Percent",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      "${data.referralPercent}%",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.colorFBF8FF,
                          fontSize: TextSizeUtility.textSize14.sp),
                    ),
                  ],
                )
              ],
            ),
            Divider(
              color: ColorUtility.color999999.withOpacity(0.20),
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
                  "\$${data.usdAmount}~${data.amount}",
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize14.sp),
                ),
                // Column(
                //   crossAxisAlignment: CrossAxisAlignment.start,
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
              ],
            ),
            Divider(
              color: ColorUtility.color999999.withOpacity(0.20),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Joining Date",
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
          ],
        ),
      );
    },
  );
}
