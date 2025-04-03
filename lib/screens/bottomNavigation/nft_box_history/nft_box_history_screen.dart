import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class NftBoxHistoryScreen extends StatelessWidget {
  const NftBoxHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtility.color0E0E0F,
      appBar: appbarOnlyTitleCenter("NFT Box History",
          centerTitle: false, isBackBtnShow: true),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Invested History",
                style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                    .copyWith(fontSize: 16.sp),
              ),
              SizedBox(
                height: 16.h,
              ),
              Expanded(
                child: ListView.builder(
                    itemCount: 10,
                    shrinkWrap: true,
                    itemBuilder: (context, i) {
                      return Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                color: ColorUtility.color050505,
                                borderRadius: BorderRadius.circular(12.sp),
                                border: Border.all(
                                    width: 0.5,
                                    color: ColorUtility.color999999)),
                            child: Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(8.w),
                                  width: getWidth(),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(12.sp),
                                          topRight: Radius.circular(12.sp)),
                                      color: ColorUtility.color5383D2
                                          .withValues(alpha: 0.20)),
                                  child: Text(
                                    'Transaction Successful',
                                    style: StyleUtility
                                        .soraRegularFBF8FFTextStyle
                                        .copyWith(fontSize: 10.sp),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        children: [
                                          Text(
                                            "Invested Date",
                                            style: StyleUtility
                                                .soraRegular999999TextStyle
                                                .copyWith(fontSize: 10.sp),
                                          ),
                                          SizedBox(
                                            height: 7.h,
                                          ),
                                          Text(
                                            "05-08-2024",
                                            style: StyleUtility
                                                .soraRegular999999TextStyle
                                                .copyWith(
                                                    fontSize: 12.sp,
                                                    color: ColorUtility
                                                        .colorD0D0D0),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 10.w,
                                      ),
                                      Column(
                                        children: [
                                          Text(
                                            "Valid Till",
                                            style: StyleUtility
                                                .soraRegular999999TextStyle
                                                .copyWith(fontSize: 10.sp),
                                          ),
                                          SizedBox(
                                            height: 7.h,
                                          ),
                                          Text(
                                            "05-08-2024",
                                            style: StyleUtility
                                                .soraRegular999999TextStyle
                                                .copyWith(
                                                    fontSize: 12.sp,
                                                    color: ColorUtility
                                                        .colorF44336),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 10.w,
                                      ),
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Text(
                                              "Amount",
                                              style: StyleUtility
                                                  .soraRegular999999TextStyle
                                                  .copyWith(fontSize: 10.sp),
                                            ),
                                            SizedBox(
                                              height: 7.h,
                                            ),
                                            Text(
                                              "+\$500000",
                                              style: StyleUtility
                                                  .soraBoldFBF8FFTextStyle
                                                  .copyWith(
                                                      fontSize: 12.sp,
                                                      color: ColorUtility
                                                          .color20BF55),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: 5.w,
                                      ),
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Text(
                                              "MNT",
                                              style: StyleUtility
                                                  .soraRegular999999TextStyle
                                                  .copyWith(fontSize: 10.sp),
                                            ),
                                            SizedBox(
                                              height: 7.h,
                                            ),
                                            Text(
                                              "8503.83",
                                              style: StyleUtility
                                                  .soraBoldFBF8FFTextStyle
                                                  .copyWith(
                                                      fontSize: 12.sp,
                                                      color: ColorUtility
                                                          .color56E3FF),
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
                          SizedBox(
                            height: 15.sp,
                          )
                        ],
                      );
                    }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
