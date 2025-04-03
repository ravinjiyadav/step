import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/subsciption/expansion_container_list.dart';
import 'package:step_app/screens/drawer_menu/subsciption/subscription_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class NftBoxSubscriptionPage extends StatelessWidget {
  final SubscriptionController controller;
  const NftBoxSubscriptionPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
            border: Border.all(color: ColorUtility.color434343, width: 0.91),
            borderRadius: BorderRadius.circular(11),
            boxShadow: [
              BoxShadow(color: ColorUtility.color000000.withValues(alpha: 0.10))
            ],
            color: ColorUtility.color000000.withValues(alpha: 0.10)),
        child: Stack(alignment: Alignment.topCenter, children: [
          SizedBox(
            height: 190.h,
            width: getWidth(),
            child: Image.asset(
              ImageUtility.commonFooterBgImg,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
              padding: EdgeInsets.all(14.w),
              child: Column(children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "NFT Box",
                      style: StyleUtility.soraSemiBoldFBF8FFTextStyle.copyWith(
                        fontSize: 22.sp,
                      ),
                    ),
                    Text(
                      "\$500",
                      style: StyleUtility.soraSemiBoldFBF8FFTextStyle.copyWith(
                        fontSize: 16.sp,
                      ),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total Investment",
                      style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
                          fontSize: 12.sp, color: ColorUtility.colorD3D3AF),
                    ),
                    Text(
                      "8503.83 MNT",
                      style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
                          fontSize: 12.sp, color: ColorUtility.colorD3D3AF),
                    )
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        width: 40.w,
                        child: Image.asset(ImageUtility.sprinkleLeft),
                      ),
                      Column(
                        children: [
                          SizedBox(
                            width: 105.w,
                            height: 137.w,
                            child: Image.asset(
                              ImageUtility.nftBoxImg,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 40.w,
                        child: Image.asset(ImageUtility.sprinkleLeft),
                      ),
                    ],
                  ),
                ),
                Container(
                    decoration: BoxDecoration(
                      // borderRadius: BorderRadius.circular(12),
                      // border: Border.all(
                      //     color: Colors.blueAccent, width: 2), // Border added
                      // gradient: const LinearGradient(
                      //   colors: [Colors.black, Colors.blueGrey],
                      //   begin: Alignment.topLeft,
                      //   end: Alignment.bottomRight,
                      // ),
                      borderRadius: BorderRadius.circular(12.w),
                      border: Border.all(
                          color: ColorUtility.colorFFFFF, width: 0.91),
                      // gradient: const LinearGradient(
                      //   colors: [Colors.black, Colors.blueGrey],
                      //   begin: Alignment.topLeft,
                      //   end: Alignment.bottomRight,
                      // ),
                    ),
                    child: Theme(
                        data: Theme.of(context)
                            .copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                            collapsedIconColor: ColorUtility.colorFFFFF,
                            iconColor: ColorUtility.colorFFFFF,
                            tilePadding: EdgeInsets.symmetric(horizontal: 15.w),
                            title: Text(
                              "View Details",
                              style: StyleUtility.soraRegularFFFFFTextStyle
                                  .copyWith(
                                fontSize: TextSizeUtility.textSize14.sp,
                              ),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    ExpansionContainerList(
                                      title: "Valid Till",
                                      subTitle: "1 Year",
                                    ),
                                    ExpansionContainerList(
                                      title: "Max Steps",
                                      subTitle: "10000",
                                    ),
                                    ExpansionContainerList(
                                      title: "Per Day Reward",
                                      subTitle: "Up to 0.8%",
                                    ),
                                    CustomButton(
                                        height: 36.h,
                                        borderRadius:4.0 ,
                                        onTap: (){
                                          Routes.nftboxHistoryScreen();
                                        },
                                        buttonText: "View Invested History"),
                                        SizedBox(height: 8.h,),
                                  ],
                                ),
                              ),
                            ])))
              ]))
        ]));
  }
}
