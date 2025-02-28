import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class VestingAmountTransferScreen extends StatelessWidget {
  const VestingAmountTransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Vesting Wallet",
            centerTitle: false, isBackBtnShow: true),
        body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: getWidth(),
                  padding: EdgeInsets.all(8.sp),
                  decoration: BoxDecoration(
                      border: Border(
                    bottom: BorderSide(
                      color: ColorUtility.color999999.withValues(alpha: 0.25),
                      width: 1.0,
                    ),
                    top: BorderSide(
                      color: ColorUtility.color999999.withValues(alpha: 0.25),
                      width: 1.0,
                    ),
                  )),
                  child: Text(
                    "Transfer amount",
                    textAlign: TextAlign.center,
                    style: StyleUtility.ts16white400SoroFBF8FF,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                      itemCount: 20,
                      shrinkWrap: true,
                      padding: EdgeInsets.only(top: 10.0),
                      itemBuilder: (context, i) {
                        return Container(
                          margin: EdgeInsets.only(top: 20.0),
                          decoration: BoxDecoration(
                            color: ColorUtility.color151515,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Column(
                            children: [
                              Container(
                                height: 24.h,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                ),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(8.w),
                                      topLeft: Radius.circular(8.w),
                                    ),
                                    gradient: LinearGradient(
                                        colors:
                                            ColorUtility.borderColor30opacity)),
                                child: Row(
                                  children: [
                                    Text("Released MNT",
                                        style: StyleUtility
                                            .soraRegular999999TextStyle
                                            .copyWith(
                                                fontSize: TextSizeUtility
                                                    .textSize12.sp)),
                                    Container()
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(8.w),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Amount",
                                          style: StyleUtility
                                              .soraRegular999999TextStyle
                                              .copyWith(
                                                  fontSize: TextSizeUtility
                                                      .textSize10.sp),
                                        ),
                                        SizedBox(
                                          height: 7.h,
                                        ),
                                        Text(
                                          "500 MNT",
                                          style: StyleUtility
                                              .soraRegular999999TextStyle
                                              .copyWith(
                                                  color:
                                                      ColorUtility.colorFBF8FF,
                                                  fontSize: TextSizeUtility
                                                      .textSize12.sp),
                                        )
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Date",
                                          style: StyleUtility
                                              .soraRegular999999TextStyle
                                              .copyWith(
                                                  fontSize: TextSizeUtility
                                                      .textSize10.sp),
                                        ),
                                        SizedBox(
                                          height: 2.h,
                                        ),
                                        Text(
                                          "10/08/23",
                                          style: StyleUtility
                                              .soraRegular2F3034TextStyle
                                              .copyWith(
                                                  color:
                                                      ColorUtility.colorFBF8FF,
                                                  fontSize: TextSizeUtility
                                                      .textSize12.sp),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Status",
                                          style: StyleUtility
                                              .soraRegular999999TextStyle
                                              .copyWith(
                                                  fontSize: TextSizeUtility
                                                      .textSize12.sp),
                                        ),
                                        SizedBox(
                                          height: 7.h,
                                        ),
                                        Text(
                                          "Success",
                                          style: StyleUtility
                                              .soraRegular2F3034TextStyle
                                              .copyWith(
                                                  color:
                                                      ColorUtility.colorFBF8FF,
                                                  // color:
                                                  //     ColorUtility.color20CA3B,
                                                  fontSize: TextSizeUtility
                                                      .textSize12.sp),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );

                        // Container(
                        //     margin: EdgeInsets.only(top: 15.0),
                        //     padding: EdgeInsets.all(8.w),
                        //     decoration: BoxDecoration(
                        //       color: ColorUtility.color151515,
                        //       borderRadius: BorderRadius.circular(8.0),
                        //     ),
                        //     child:

                        //     RichText(
                        //       text: TextSpan(
                        //         style: StyleUtility.soraRegular999999TextStyle
                        //             .copyWith(
                        //           fontSize: 14.sp,
                        //         ),
                        //         children: const <TextSpan>[
                        //           TextSpan(
                        //               text: '100',
                        //               style: TextStyle(
                        //                 color: ColorUtility.colorFBF8FF,
                        //               )),
                        //           TextSpan(
                        //             text:
                        //                 ' MNT will be Released on 25th Feb 2026',
                        //           ),
                        //         ],
                        //       ),
                        //     ));
                      }),
                )
              ],
            )));
  }
}
