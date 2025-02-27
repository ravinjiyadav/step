import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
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
                            margin: EdgeInsets.only(top: 15.0),
                            padding: EdgeInsets.all(8.w),
                            decoration: BoxDecoration(
                              color: ColorUtility.color151515,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: RichText(
                              text: TextSpan(
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                  fontSize: 14.sp,
                                ),
                                children: const <TextSpan>[
                                  TextSpan(
                                      text: '100',
                                      style: TextStyle(
                                        color: ColorUtility.colorFBF8FF,
                                      )),
                                  TextSpan(
                                    text:
                                        ' MNT will be Released on 25th Feb 2026',
                                  ),
                                ],
                              ),
                            ));
                      }),
                )
              ],
            )));
  }
}
