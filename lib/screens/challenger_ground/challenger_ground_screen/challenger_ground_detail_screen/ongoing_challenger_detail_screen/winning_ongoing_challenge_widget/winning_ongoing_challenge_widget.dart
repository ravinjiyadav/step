import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class WinningOngoinChallengerScreen extends StatelessWidget {
  const WinningOngoinChallengerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: ColorUtility.borderButtonColor20opacity)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Winnings",
                    style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: ColorUtility.colorFFFFF .withValues(alpha:0.5)),
                  ),
                  Row(
                    children: [
                      Image.asset(
                        ImageUtility.coinIcon,
                        width: 10.w,
                      ),
                      Text(
                        "17500 MNT",
                        style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                            fontSize: 12.sp,
                            color: ColorUtility.colorFFFFF .withValues(alpha:0.5)),
                      ),
                    ],
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Winners",
                    style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: ColorUtility.colorFFFFF .withValues(alpha:0.5)),
                  ),
                  Text(
                    "Winning",
                    style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: ColorUtility.colorFFFFF .withValues(alpha:0.5)),
                  )
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Entry Fee",
                    style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: ColorUtility.colorFFFFF .withValues(alpha:0.5)),
                  ),
                  Text(
                    "Winning",
                    style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: ColorUtility.colorFFFFF .withValues(alpha:0.5)),
                  )
                ],
              ),
            ],
          ),
        ),
        sizedboxheight(6.h),
        Divider(
          color: ColorUtility.color7D7D7D .withValues(alpha:0.50),
          height: 1.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              "Rank",
              style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                fontSize: 12.sp,
              ),
            ),
            Container(
              height: 30.h,
              color: ColorUtility.color7D7D7D .withValues(alpha:0.50),
              width: 1.w,
            ),
            Text(
              "Winnings",
              style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                fontSize: 12.sp,
              ),
            )
          ],
        ),
        Divider(
          color: ColorUtility.color7D7D7D .withValues(alpha:0.50),
          height: 1.h,
        ),
        Expanded(
          // height: 215.h,
          child: ListView.builder(
              itemCount: 40,
              shrinkWrap: true,
              itemBuilder: (context, i) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.h),
                  child: Column(
                    children: [
                      sizedboxheight(10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Stack(
                            children: [
                              Image.asset(
                                ImageUtility.winDesignIcon,
                                width: 20.w,
                              ),
                              Positioned(
                                  left: 7.w,
                                  bottom: 1.h,
                                  child: Center(
                                    child: Text(
                                      "1",
                                      style: StyleUtility.soraBoldFFFFFTextStyle
                                          .copyWith(
                                              fontSize: 12.25,
                                              fontWeight: FontWeight.w800),
                                    ),
                                  ))
                            ],
                          ),
                          Row(
                            children: [
                              Image.asset(
                                ImageUtility.coinIcon,
                                width: 12.w,
                              ),
                              Text(
                                "17500 MNT",
                                style: StyleUtility.soraRegularFFFFFTextStyle
                                    .copyWith(
                                        fontSize: 12.sp,
                                        color: ColorUtility.colorFFFFF
                                             .withValues(alpha:0.5)),
                              ),
                            ],
                          )
                        ],
                      ),
                      sizedboxheight(10.h),
                      Divider(
                        color: ColorUtility.color787880 .withValues(alpha:0.20),
                        height: 1.h,
                      ),
                    ],
                  ),
                );
              }),
        ),
      ],
    );
  }
}
