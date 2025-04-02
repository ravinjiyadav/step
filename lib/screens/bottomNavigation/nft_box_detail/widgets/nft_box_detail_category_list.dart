import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/nft_box_detail_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class NftBoxDetailCategoryList extends StatelessWidget {
  final NftBoxDetailController controller;
  const NftBoxDetailCategoryList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Category",
          style: StyleUtility.soraSemiBoldFFFFFTextStyle.copyWith(
            fontSize: 16.sp,
          ),
        ),
        SizedBox(
          height: 16.sp,
        ),
        SizedBox(
          height: 355.h,
          child: ListView.builder(
              itemCount: 3,
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemBuilder: (context, i) {
                return Row(
                  children: [
                    i == 0
                        ? Column(
                            children: [
                              Container(
                                width: 150.sp,
                                height: 25.h,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: ColorUtility.colorFFFFF
                                            .withValues(alpha: 0.10),
                                        width: 1.0),
                                    gradient: LinearGradient(
                                        colors:
                                            ColorUtility.borderColor30opacity),
                                    borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(8.w),
                                        topRight: Radius.circular(8.w))),
                                child: Text(
                                  "Purchased",
                                  style: StyleUtility.soraSemiBoldFFFFFTextStyle
                                      .copyWith(
                                          color: ColorUtility.color53CFD2,
                                          fontSize: 12.sp),
                                ),
                              ),
                              Container(
                                width: 185.sp,
                                height: 320.h,
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            ImageUtility.categoryBgImg),
                                        fit: BoxFit.fill)),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 65.h,
                                      child: Stack(children: [
                                        Container(
                                          width: 185.sp,
                                          height: 40.h,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: ColorUtility.colorFFFFF
                                                      .withValues(alpha: 0.10),
                                                  width: 1.0),
                                              gradient: LinearGradient(
                                                  colors: ColorUtility
                                                      .borderColor30opacity),
                                              borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(8.w),
                                                  topRight:
                                                      Radius.circular(8.w))),
                                        ),
                                        Positioned(
                                            bottom: 1.sp,
                                            left: 65.sp,
                                            child: Container(
                                                height: 50.sp,
                                                width: 50.sp,
                                                padding: EdgeInsets.all(4.w),
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    gradient: LinearGradient(
                                                        colors: ColorUtility
                                                            .blueGradientColorDisable)),
                                                child: Container(
                                                  padding: EdgeInsets.all(3.w),
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      gradient: LinearGradient(
                                                          colors: ColorUtility
                                                              .blueGradientColor)),
                                                  child: Text(
                                                    "3",
                                                    style: StyleUtility
                                                        .soraBoldFFFFFTextStyle
                                                        .copyWith(
                                                            fontSize: 21.sp),
                                                  ),
                                                )))
                                      ]),
                                    ),
                                    Text(
                                      "Connector",
                                      style: StyleUtility
                                          .soraSemiBoldFFFFFTextStyle
                                          .copyWith(fontSize: 14.sp),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 10.0, horizontal: 8.sp),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Divider(
                                            color: ColorUtility.color252526,
                                          ),
                                          Text(
                                            "Investment Range",
                                            style: StyleUtility
                                                .soraRegularFFFFFTextStyle
                                                .copyWith(fontSize: 10.sp),
                                          ),
                                          SizedBox(
                                            height: 5.h,
                                          ),
                                          Text(
                                            "\$100 - \$900",
                                            style: StyleUtility
                                                .soraBoldFFFFFTextStyle
                                                .copyWith(fontSize: 12.sp),
                                          ),
                                          Divider(
                                            color: ColorUtility.color252526,
                                          ),
                                          Text(
                                            "ROI(%)",
                                            style: StyleUtility
                                                .soraRegularFFFFFTextStyle
                                                .copyWith(fontSize: 10.sp),
                                          ),
                                          SizedBox(
                                            height: 5.h,
                                          ),
                                          Text(
                                            "0.5%",
                                            style: StyleUtility
                                                .soraBoldFFFFFTextStyle
                                                .copyWith(fontSize: 12.sp),
                                          ),
                                          Divider(
                                            color: ColorUtility.color252526,
                                          ),
                                          SizedBox(
                                            height: 5.h,
                                          ),
                                          Container(
                                            padding: EdgeInsets.all(6.sp),
                                            decoration: BoxDecoration(
                                                color: ColorUtility.colorB32FFF
                                                    .withValues(alpha: 0.10),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        4.sp)),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "Booster %",
                                                      style: StyleUtility
                                                          .soraSemiBoldFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 10.sp,
                                                              color: ColorUtility
                                                                  .color00FF26),
                                                    ),
                                                    Text(
                                                      "0.55%",
                                                      style: StyleUtility
                                                          .soraBoldFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 10.sp,
                                                              color: ColorUtility
                                                                  .colorFFFFF),
                                                    )
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5.sp,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "ROI After 1st Referral",
                                                      style: StyleUtility
                                                          .soraRegularFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 5.sp,
                                                              color: ColorUtility
                                                                  .colorFFFFF),
                                                    ),
                                                    SizedBox(
                                                      width: 20.w,
                                                    ),
                                                    Text(
                                                      "On Same or Above",
                                                      style: StyleUtility
                                                          .soraRegularFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 5.sp,
                                                              color: ColorUtility
                                                                  .colorFFFFF),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          Container(
                                            padding: EdgeInsets.all(6.sp),
                                            decoration: BoxDecoration(
                                                color: ColorUtility.colorB32FFF
                                                    .withValues(alpha: 0.10),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        4.sp)),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "Booster %",
                                                      style: StyleUtility
                                                          .soraSemiBoldFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 10.sp,
                                                              color: ColorUtility
                                                                  .color00FF26),
                                                    ),
                                                    Text(
                                                      "0.55%",
                                                      style: StyleUtility
                                                          .soraBoldFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 10.sp,
                                                              color: ColorUtility
                                                                  .colorFFFFF),
                                                    )
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5.sp,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "ROI After 1st Referral",
                                                      style: StyleUtility
                                                          .soraRegularFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 5.sp,
                                                              color: ColorUtility
                                                                  .colorFFFFF),
                                                    ),
                                                    SizedBox(
                                                      width: 20.w,
                                                    ),
                                                    Text(
                                                      "On Same or Above",
                                                      style: StyleUtility
                                                          .soraRegularFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 5.sp,
                                                              color: ColorUtility
                                                                  .colorFFFFF),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              Container(
                                width: 150.sp,
                                height: 25.h,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: ColorUtility.colorFFFFF
                                            .withValues(alpha: 0.10),
                                        width: 1.0),
                                    gradient: LinearGradient(
                                        colors:
                                            ColorUtility.borderColor30opacity),
                                    borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(8.w),
                                        topRight: Radius.circular(8.w))),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 11.sp,
                                      child: Image.asset(
                                        ImageUtility.unlockIcon,
                                        color: ColorUtility.colorFFFFF,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    Text(
                                      "Unlock",
                                      style: StyleUtility
                                          .soraRegularFFFFFTextStyle
                                          .copyWith(fontSize: 12.sp),
                                    )
                                  ],
                                ),
                              ),
                              Container(
                                width: 185.sp,
                                height: 320.h,
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            ImageUtility.categoryBgImg),
                                        fit: BoxFit.fill)),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 65.h,
                                      child: Stack(children: [
                                        Container(
                                          width: 185.sp,
                                          height: 40.h,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: ColorUtility.colorFFFFF
                                                      .withValues(alpha: 0.10),
                                                  width: 1.0),
                                              gradient: LinearGradient(
                                                  colors: ColorUtility
                                                      .borderColor30opacity),
                                              borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(8.w),
                                                  topRight:
                                                      Radius.circular(8.w))),
                                        ),
                                        Positioned(
                                            bottom: 1.sp,
                                            left: 65.sp,
                                            child: Container(
                                                height: 50.sp,
                                                width: 50.sp,
                                                padding: EdgeInsets.all(4.w),
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    gradient: LinearGradient(
                                                        colors: ColorUtility
                                                            .blueGradientColorDisable)),
                                                child: Container(
                                                  padding: EdgeInsets.all(3.w),
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      gradient: LinearGradient(
                                                          colors: ColorUtility
                                                              .blueGradientColor)),
                                                  child: Text(
                                                    "2",
                                                    style: StyleUtility
                                                        .soraBoldFFFFFTextStyle
                                                        .copyWith(
                                                            fontSize: 21.sp),
                                                  ),
                                                )))
                                      ]),
                                    ),
                                    Text(
                                      "Builder",
                                      style: StyleUtility
                                          .soraSemiBoldFFFFFTextStyle
                                          .copyWith(
                                              fontSize: 14.sp,
                                              color: ColorUtility.color6B6B6B),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 10.0, horizontal: 8.sp),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Divider(
                                            color: ColorUtility.color252526,
                                          ),
                                          Text(
                                            "Investment Range",
                                            style: StyleUtility
                                                .soraRegularFFFFFTextStyle
                                                .copyWith(
                                                    fontSize: 10.sp,
                                                    color: ColorUtility
                                                        .color6B6B6B),
                                          ),
                                          SizedBox(
                                            height: 5.h,
                                          ),
                                          Text(
                                            "\$100 - \$900",
                                            style: StyleUtility
                                                .soraBoldFFFFFTextStyle
                                                .copyWith(
                                                    fontSize: 12.sp,
                                                    color: ColorUtility
                                                        .color6B6B6B),
                                          ),
                                          Divider(
                                            color: ColorUtility.color252526,
                                          ),
                                          Text(
                                            "ROI(%)",
                                            style: StyleUtility
                                                .soraRegularFFFFFTextStyle
                                                .copyWith(
                                                    fontSize: 10.sp,
                                                    color: ColorUtility
                                                        .color6B6B6B),
                                          ),
                                          SizedBox(
                                            height: 5.h,
                                          ),
                                          Text(
                                            "0.5%",
                                            style: StyleUtility
                                                .soraBoldFFFFFTextStyle
                                                .copyWith(
                                                    fontSize: 12.sp,
                                                    color: ColorUtility
                                                        .color6B6B6B),
                                          ),
                                          Divider(
                                            color: ColorUtility.color252526,
                                          ),
                                          SizedBox(
                                            height: 5.h,
                                          ),
                                          Container(
                                            padding: EdgeInsets.all(6.sp),
                                            decoration: BoxDecoration(
                                                color: ColorUtility.colorB32FFF
                                                    .withValues(alpha: 0.10),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        4.sp)),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "Booster %",
                                                      style: StyleUtility
                                                          .soraSemiBoldFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 10.sp,
                                                              color: ColorUtility
                                                                  .color006810),
                                                    ),
                                                    Text(
                                                      "0.55%",
                                                      style: StyleUtility
                                                          .soraBoldFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 10.sp,
                                                              color: ColorUtility
                                                                  .color6B6B6B),
                                                    )
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5.sp,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "ROI After 1st Referral",
                                                      style: StyleUtility
                                                          .soraRegularFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 5.sp,
                                                              color: ColorUtility
                                                                  .color6B6B6B),
                                                    ),
                                                    SizedBox(
                                                      width: 20.w,
                                                    ),
                                                    Text(
                                                      "On Same or Above",
                                                      style: StyleUtility
                                                          .soraRegularFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 5.sp,
                                                              color: ColorUtility
                                                                  .color6B6B6B),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          Container(
                                            padding: EdgeInsets.all(6.sp),
                                            decoration: BoxDecoration(
                                                color: ColorUtility.colorB32FFF
                                                    .withValues(alpha: 0.10),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        4.sp)),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "Booster %",
                                                      style: StyleUtility
                                                          .soraSemiBoldFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 10.sp,
                                                              color: ColorUtility
                                                                  .color006810),
                                                    ),
                                                    Text(
                                                      "0.55%",
                                                      style: StyleUtility
                                                          .soraBoldFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 10.sp,
                                                              color: ColorUtility
                                                                  .color6B6B6B),
                                                    )
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 5.sp,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "ROI After 1st Referral",
                                                      style: StyleUtility
                                                          .soraRegularFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 5.sp,
                                                              color: ColorUtility
                                                                  .color6B6B6B),
                                                    ),
                                                    SizedBox(
                                                      width: 20.w,
                                                    ),
                                                    Text(
                                                      "On Same or Above",
                                                      style: StyleUtility
                                                          .soraRegularFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 5.sp,
                                                              color: ColorUtility
                                                                  .color6B6B6B),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                    SizedBox(
                      width: 20.w,
                    ),
                  ],
                );
              }),
        )
      ],
    );
  }
}
