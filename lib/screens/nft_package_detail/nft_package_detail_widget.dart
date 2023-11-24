// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

Widget nftDetailData() {
  return Container(
    // height: 634.h,
    width: getWidth(),
    padding: EdgeInsets.all(8.w),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.w),
        gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
    child: Column(
      children: [
        Container(
          width: getWidth(0.9),
          height: 184.h,
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: ExactAssetImage(ImageUtility.detailBgImage),
                  fit: BoxFit.contain)),
          child: Image.asset(ImageUtility.nftDetailImage),
        ),
        sizedboxheight(13),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "WALKER",
                  style: StyleUtility.ts16white600SoroFBFBFF,
                ),
                sizedboxheight(5),
                Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                      color: ColorUtility.color999999.withOpacity(0.10)),
                  child: Text(
                    "\$100~222.39 MNT",
                    style: StyleUtility.ts12white400Soro
                        .copyWith(color: ColorUtility.color999999),
                  ),
                )
              ],
            ),
            buyBtn()
          ],
        ),
        sizedboxheight(20),
        commanDataContainer("Type of NFT", "Basic NFT"),
        sizedboxheight(8),
        commanDataContainer(
            "Subscription Period\n(Starts after App launch)", "1 Year"),
        sizedboxheight(8),
        commanDataContainer("Capacity (Steps)", "10,000"),
        sizedboxheight(8),
        commanDataContainer("Per Month Reward", "1.00%"),
        sizedboxheight(8),
        commanDataContainer("Total Supply", "4,000 NFTs"),
        sizedboxheight(8),
        commanDataContainer("Sold", "287 NFT"),
      ],
    ),
  );
}

Widget buyBtn() {
  return CustomButton(
    buttonText: "Buy",
    width: getWidth(0.24),
    height: 26.h,
    fontsize: 12.sp,
    borderRadius: 2.r,
    onTap: () {
      Routes.settingScreen();
    },
  );
}

Widget commanDataContainer(firstText, secondText) {
  return Container(
    padding: EdgeInsets.all(8.w),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(
            color: ColorUtility.colorFFFFF.withOpacity(0.50), width: 0.2),
        gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
            child: Text(
          firstText,
          style: StyleUtility.ts14white400Soro
              .copyWith(color: ColorUtility.colorDBDBDB),
        )),
        Text(
          secondText,
          style: StyleUtility.ts14white400Soro
              .copyWith(color: ColorUtility.colorDBDBDB),
        ),
      ],
    ),
  );
}

////////////////////////////Recent purchase
Widget recentPurchase() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Recent Purchase",
        style: StyleUtility.ts16white400SoroFBF8FF,
      ),
      sizedboxheight(10),
      ListView.builder(
          itemCount: 5,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, i) {
            return Container(
              // height: 208,
              padding: EdgeInsets.all(8.0),
              margin: EdgeInsets.only(top: 20.0),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(8.0),
                  gradient:
                      LinearGradient(colors: ColorUtility.borderButtonColor)),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Date",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          Text(
                            "7 minutes ago",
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
                            "NFT Type",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          Text(
                            "Basic NFT",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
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
                            "NFT ID",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          Text(
                            "162421515111",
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
                            "Price MNT",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          Text(
                            "22.12 MNT",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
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
                            "Price USD",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          Text(
                            "\$100",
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
                            "Purchased By",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.color999999,
                                    fontSize: TextSizeUtility.textSize12.sp),
                          ),
                          Text(
                            "\$100",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.colorFBF8FF,
                                    fontSize: TextSizeUtility.textSize14.sp),
                          ),
                        ],
                      )
                    ],
                  ),
                  Divider(
                    color: ColorUtility.color999999.withOpacity(0.20),
                  )
                ],
              ),
            );
          }),
    ],
  );
}
