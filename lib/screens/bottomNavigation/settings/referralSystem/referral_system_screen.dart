// ignore_for_file: prefer_const_constructors, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class ReferralSystemScreen extends StatefulWidget {
  const ReferralSystemScreen({super.key});

  @override
  State<ReferralSystemScreen> createState() => _ReferralSystemScreenState();
}

class _ReferralSystemScreenState extends State<ReferralSystemScreen> {
  int isSelect = 1;
  String text =
      "https://stepmint.io signup/0x53d6895e24164289cdfe08d0e7909936df8b51a3";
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
            'Referral System',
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
                            child: Image.asset(ImageUtility.referralSystemImage,
                                width: MediaQuery.of(context).size.width),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                rowGradientContainer("1", "Refer Your Friends"),
                                SizedBox(
                                  width: 5.w,
                                ),
                                rowGradientContainer("2", "They Purchase Plan"),
                                SizedBox(
                                  width: 5.w,
                                ),
                                rowGradientContainer("3", "You Start Earning")
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 24.h,
                          ),
                          Text(
                            "Referral Code",
                            style: StyleUtility.headerTextStyle.copyWith(
                                fontSize: TextSizeUtility.textSize14.sp),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Container(
                            height: 48,
                            padding: EdgeInsets.all(10.0),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(
                                    color: Colors.white, width: 0.25)),
                            child: Row(
                              children: [
                                Expanded(
                                    child: Text(
                                  text,
                                  style: StyleUtility.soraBoldE8E8E8TextStyle
                                      .copyWith(
                                          fontSize:
                                              TextSizeUtility.textSize10.sp),
                                )),
                                InkWell(
                                  onTap: () {
                                    Clipboard.setData(
                                        ClipboardData(text: text));
                                    // -> show a notification
                                  },
                                  child: Container(
                                    height: 32,
                                    width: 38,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        gradient: LinearGradient(
                                            colors: ColorUtility
                                                .blueGradientColor)),
                                    child: SizedBox(
                                        height: 16.h,
                                        width: 16.w,
                                        child: Image.asset(ImageUtility.copy)),
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 24.h,
                          ),
                          CustomButton(buttonText: "Refer Now"),
                          SizedBox(
                            height: 24.h,
                          ),
                          Container(
                            height: 200,
                            padding: EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                gradient: LinearGradient(
                                    colors: ColorUtility
                                        .borderButtonColor20opacity)),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      "Direct Refers",
                                      style: StyleUtility.headerTextStyle
                                          .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp,
                                              color: ColorUtility.colorD0D0D0),
                                    )),
                                    Text(
                                      "0",
                                      style: StyleUtility.headerTextStyle
                                          .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp,
                                              color: ColorUtility.colorD0D0D0),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Divider(
                                  color: ColorUtility.colorFBF8FF
                                      .withOpacity(0.10),
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      "Total Income",
                                      style: StyleUtility.headerTextStyle
                                          .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp,
                                              color: ColorUtility.colorD0D0D0),
                                    )),
                                    Text(
                                      "\$ 0",
                                      style: StyleUtility.headerTextStyle
                                          .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp,
                                              color: ColorUtility.colorD0D0D0),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Divider(
                                  color: ColorUtility.colorFBF8FF
                                      .withOpacity(0.10),
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      "Email",
                                      style: StyleUtility.headerTextStyle
                                          .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp,
                                              color: ColorUtility.colorD0D0D0),
                                    )),
                                    Text(
                                      "stepmint.io@gmail.com",
                                      style: StyleUtility.headerTextStyle
                                          .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp,
                                              color: ColorUtility.colorD0D0D0),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Divider(
                                  color: ColorUtility.colorFBF8FF
                                      .withOpacity(0.10),
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      "Rank",
                                      style: StyleUtility.headerTextStyle
                                          .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp,
                                              color: ColorUtility.colorD0D0D0),
                                    )),
                                    Text(
                                      "TRAINEE",
                                      style: StyleUtility.headerTextStyle
                                          .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp,
                                              color: ColorUtility.colorD0D0D0),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Divider(
                                  color: ColorUtility.colorFBF8FF
                                      .withOpacity(0.10),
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
                                      "History",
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
                                      "Referral User List",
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
                            ],
                          ),

                          isSelect == 1
                              ? // History tab
                              ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: 5,
                                  itemBuilder: (context, index) {
                                    return Container(
                                      height: 208,
                                      padding: EdgeInsets.all(8.0),
                                      margin: EdgeInsets.only(top: 20.0),
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                              color: Colors.white
                                                  .withOpacity(0.2)),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          gradient: LinearGradient(
                                              colors: ColorUtility
                                                  .borderButtonColor)),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                children: [
                                                  Text(
                                                    "Name",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "John",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "Referral Percentage",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "5.0%",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                          Divider(
                                            color: ColorUtility.color999999
                                                .withOpacity(0.20),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                children: [
                                                  Text(
                                                    "Amount",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "\$5,012",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "Joining Date",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "10/10/23",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                          Divider(
                                            color: ColorUtility.color999999
                                                .withOpacity(0.20),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                children: [
                                                  Text(
                                                    "Name",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "John",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "Referral Percentage",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "5.0%",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                          Divider(
                                            color: ColorUtility.color999999
                                                .withOpacity(0.20),
                                          )
                                        ],
                                      ),
                                    );
                                  },
                                )
                              :
                              // Referral User List tab
                              ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: 5,
                                  itemBuilder: (context, index) {
                                    return Container(
                                      height: 208,
                                      padding: EdgeInsets.all(8.0),
                                      margin: EdgeInsets.only(top: 20.0),
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                              color: Colors.white
                                                  .withOpacity(0.2)),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          gradient: LinearGradient(
                                              colors: ColorUtility
                                                  .borderButtonColor)),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                children: [
                                                  Text(
                                                    "Name",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "John",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "Referral Percentage",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "5.0%",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                          Divider(
                                            color: ColorUtility.color999999
                                                .withOpacity(0.20),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                children: [
                                                  Text(
                                                    "Amount",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "\$5,012",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "Joining Date",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "10/10/23",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                          Divider(
                                            color: ColorUtility.color999999
                                                .withOpacity(0.20),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                children: [
                                                  Text(
                                                    "Name",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "John",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "Referral Percentage",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color999999,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize12
                                                                    .sp),
                                                  ),
                                                  Text(
                                                    "5.0%",
                                                    style: StyleUtility
                                                        .soraRegular2F3034TextStyle
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .colorFBF8FF,
                                                            fontSize:
                                                                TextSizeUtility
                                                                    .textSize14
                                                                    .sp),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                          Divider(
                                            color: ColorUtility.color999999
                                                .withOpacity(0.20),
                                          )
                                        ],
                                      ),
                                    );
                                  },
                                ),

                          // Expanded(child: Container())
                        ])))));
  }
}

Widget rowGradientContainer(textnumber, text) {
  return Row(
    children: [
      Container(
        height: 16.h,
        width: 16.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: ColorUtility.blueGradientColor)),
        child: Text(
          textnumber,
          style: StyleUtility.headerTextStyle
              .copyWith(fontSize: TextSizeUtility.textSize10.sp),
        ),
      ),
      SizedBox(
        width: 5.w,
      ),
      Text(
        text,
        style: StyleUtility.headerTextStyle
            .copyWith(fontSize: TextSizeUtility.textSize10.sp),
      )
    ],
  );
}
