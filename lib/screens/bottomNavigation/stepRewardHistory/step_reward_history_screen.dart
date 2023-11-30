// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class StepRewardHistoryScreen extends StatelessWidget {
  const StepRewardHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter("Step Reward History",
          centerTitle: false, isBackBtnShow: true),
      body: Padding(
        padding: EdgeInsets.all(14.w),
        child: Column(
          children: [
            sizedboxheight(25),
            Expanded(
              child: ListView.builder(
                  itemCount: 5,
                  shrinkWrap: true,
                  itemBuilder: (context, i) {
                    return Container(
                      padding: EdgeInsets.all(8.0),
                      margin: EdgeInsets.only(top: 15.0),
                      decoration: BoxDecoration(
                          border:
                              Border.all(color: Colors.white.withOpacity(0.2)),
                          borderRadius: BorderRadius.circular(8.0),
                          gradient: LinearGradient(
                              colors: ColorUtility.borderButtonColor)),
                      child: Column(
                        children: [
                          sizedboxheight(5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Date",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.color999999,
                                        fontSize:
                                            TextSizeUtility.textSize12.sp),
                              ),
                              Text(
                                "01/11/23",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.colorD0D0D0,
                                        fontSize:
                                            TextSizeUtility.textSize14.sp),
                              ),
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
                                    "MNT Reward",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.color999999,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp),
                                  ),
                                  Text(
                                    "1.00054101",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.colorD0D0D0,
                                            fontSize:
                                                TextSizeUtility.textSize14.sp),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "Step Count",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.color999999,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp),
                                  ),
                                  Text(
                                    "4,500",
                                    style: StyleUtility
                                        .soraRegular2F3034TextStyle
                                        .copyWith(
                                            color: ColorUtility.colorD0D0D0,
                                            fontSize:
                                                TextSizeUtility.textSize14.sp),
                                  ),
                                ],
                              )
                            ],
                          ),
                          Divider(
                            color: ColorUtility.color999999.withOpacity(0.20),
                          ),
                        ],
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
