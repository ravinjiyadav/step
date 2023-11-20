// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class MatchingBonusScreen extends StatefulWidget {
  const MatchingBonusScreen({super.key});

  @override
  State<MatchingBonusScreen> createState() => _MatchingBonusScreenState();
}

class _MatchingBonusScreenState extends State<MatchingBonusScreen> {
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
                                      Text(
                                        "0",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                color: ColorUtility.colorE8E8E8,
                                                fontSize: TextSizeUtility
                                                    .textSize14.sp),
                                      )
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
                                      Text(
                                        "\$0",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                color: ColorUtility.colorE8E8E8,
                                                fontSize: TextSizeUtility
                                                    .textSize14.sp),
                                      )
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
                                      Text(
                                        "\$0,00",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                color: ColorUtility.colorE8E8E8,
                                                fontSize: TextSizeUtility
                                                    .textSize14.sp),
                                      )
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
                          isSelect == 1
                              ? teamList()
                              : isSelect == 2
                                  ? nodes()
                                  : isSelect == 3
                                      ? bonusHistory()
                                      : Container()
                        ])))));
  }
}

Widget teamList() {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: 5,
    itemBuilder: (context, index) {
      return Container(
        height: 120,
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Email",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      "Info@espsofttech.com",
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
                      "Referred By",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      "Stepmint",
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
                  "Joining Date",
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.color999999,
                      fontSize: TextSizeUtility.textSize12.sp),
                ),
                Text(
                  "10/10/23",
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

Widget nodes() {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: 5,
    itemBuilder: (context, index) {
      return Container(
        height: 168,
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
                      "Email",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      "Info@espsofttech.com",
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
                      "Address",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      "XYZ12334",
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
                Column(
                  children: [
                    Text(
                      "Total Bussiness",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      "22.440 MNT",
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
                      "Remaining Amount",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      "12,540",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.colorFBF8FF,
                          fontSize: TextSizeUtility.textSize14.sp),
                    ),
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
                Text(
                  "Joining Date",
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.color999999,
                      fontSize: TextSizeUtility.textSize12.sp),
                ),
                Text(
                  "10/10/23",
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

Widget bonusHistory() {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: 5,
    itemBuilder: (context, index) {
      return Container(
        height: 168,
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
                  children: [
                    Text(
                      "Name",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      "John",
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
                      "3.010%",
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Type",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      "Basic NFT",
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
                      "Amount",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.color999999,
                          fontSize: TextSizeUtility.textSize12.sp),
                    ),
                    Text(
                      "\$100",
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
                  "Joining Date",
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.color999999,
                      fontSize: TextSizeUtility.textSize12.sp),
                ),
                Text(
                  "10/10/23",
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
