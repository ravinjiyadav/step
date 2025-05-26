import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/nft_box_detail_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class NftBoxDetailContainerWidget extends StatelessWidget {
  final NftBoxDetailController controller;

  const NftBoxDetailContainerWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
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
          width: 343.w,
          child: Image.asset(
            ImageUtility.commonFooterBgImg,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: EdgeInsets.all(8.w),
          child: Column(
            children: [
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
                    controller.nftDetails.value.amountUsd ?? "",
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
                    "Total Subscription",
                    style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
                        fontSize: 12.sp, color: ColorUtility.colorD3D3AF),
                  ),
                  Text(
                    controller.nftDetails.value.amountMnt ?? "",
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
                    // SizedBox(
                    //   width: 45.w,
                    //   child: Image.asset(ImageUtility.sprinkleLeft),
                    // ),
                    SizedBox(
                      width: 158.w,
                      child: Image.asset(
                        // ImageUtility.nftBoxImg,
                        ImageUtility.boxAnimationGif,
                        //  ImageUtility.nftBoxGif,
                        fit: BoxFit.contain,
                      ),
                    ),
                    // SizedBox(
                    //   width: 45.w,
                    //   child: Image.asset(ImageUtility.sprinkleLeft),
                    // ),
                  ],
                ),
              ),
              SizedBox(
                height: 10.h,
              )
            ],
          ),
        ),
      ]),
    );
  }
}
