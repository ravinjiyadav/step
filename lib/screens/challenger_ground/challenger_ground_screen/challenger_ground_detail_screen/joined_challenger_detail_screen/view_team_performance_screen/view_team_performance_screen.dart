import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:getwidget/components/progress_bar/gf_progress_bar.dart';
import 'package:getwidget/types/gf_progress_type.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class ViewTeamPerformanceScreen extends StatelessWidget {
  const ViewTeamPerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenterBackgroundColorBlack("Team Performance",
            centerTitle: false, isBackBtnShow: true),
        body: Padding(
            padding: EdgeInsets.all(10.w),
            child: Column(children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Rank",
                    style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: ColorUtility.colorFFFFF .withValues(alpha:0.5)),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                    itemCount: 40,
                    // padding: EdgeInsets.only(left: 16.w, right: 16.w),
                    shrinkWrap: true,
                    itemBuilder: (context, i) {
                      return Container(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "#8",
                                style: StyleUtility.soraSemiBoldFFFFFTextStyle
                                    .copyWith(
                                        fontSize: 11.sp,
                                        color: ColorUtility.colorFFFFF
                                             .withValues(alpha:0.8)),
                              ),
                              sizedboxWidth(5.w),
                              Image.asset(
                                ImageUtility.greenUpwardIcon,
                                width: 7.w,
                              ),
                              sizedboxWidth(10.w),
                              SizedBox(
                                  width: 34.w,
                                  child: CircleAvatar(
                                      radius: 20.r,
                                      backgroundColor: Colors.black,
                                      backgroundImage: const AssetImage(
                                          ImageUtility.profileImage))),
                              sizedboxWidth(4.w),
                              Expanded(
                                child: Column(
                                  children: [
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 8.w),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "Al****h",
                                            style: StyleUtility
                                                .ts14white400SoroFBF8FF,
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                "64,000/",
                                                style: StyleUtility
                                                    .soraSemiBoldFBF8FFTextStyle
                                                    .copyWith(fontSize: 12.sp),
                                              ),
                                              Text(
                                                "70,000",
                                                style: StyleUtility
                                                    .soraRegular999999TextStyle
                                                    .copyWith(fontSize: 12.sp),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                    sizedboxheight(5.h),
                                    GFProgressBar(
                                      percentage: 0.0,
                                      // provider.valueForHorizontalProgress,
                                      fromRightToLeft: false,
                                      lineHeight: 7.0,
                                      onProgressChanged: (val) {},
                                      type: GFProgressType.linear,
                                      backgroundColor: Colors.white,
                                      linearGradient: const LinearGradient(
                                        colors: ColorUtility.blueGradientColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ]),
                      );
                    }),
              ),
              Container(
                alignment: Alignment.center,
                height: 38.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    gradient: const LinearGradient(
                        colors: ColorUtility.blueGradientColor)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Refer a Friend & Win Challenge",
                      style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                          .copyWith(fontSize: 16.sp),
                    ),
                    sizedboxWidth(10.w),
                    Image.asset(
                      ImageUtility.shareIcon,
                      width: 20.w,
                    )
                  ],
                ),
              ),
              sizedboxheight(15.h)
            ])));
  }
}
