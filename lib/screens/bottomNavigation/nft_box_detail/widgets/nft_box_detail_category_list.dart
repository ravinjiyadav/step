import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/nft_box_detail_controller.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/nft_box_detail_model.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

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
          height: 370.h,
          child: ListView.builder(
              itemCount:
                  controller.nftDetails.value.rewardCategories?.length ?? 0,
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemBuilder: (context, i) {
                var category = controller.nftDetails.value.rewardCategories?[i];
                return Row(
                  children: [
                    Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 185.sp,
                              //  height: 320.h,
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(
                                          ImageUtility.categoryBgImg),
                                      fit: BoxFit.fill),
                                border: category?.currentCategory == true ?
                                const GradientBoxBorder(
                                  gradient: LinearGradient(colors: ColorUtility.blueGradientColor),
                                  width: 1,
                                ):null,
                                  borderRadius: BorderRadius.circular(8.r)

                              ),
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
                                                child: Container(
                                                  width: 36.h,
                                                  height: 36.h,
                                                  decoration: BoxDecoration(
                                                      border: borderCustom(),
                                                      borderRadius:
                                                          borderRadiuscircular(
                                                              18.h)),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        borderRadiuscircular(
                                                            20.h),
                                                    child: cachedNetworkImageCustom(
                                                      category?.imageUrl ?? "",
                                                        // "https://miro.medium.com/v2/resize:fit:720/format:webp/1*5zs4VM6sWvTRSwT9sAl4gg.png",
                                                        errorIcon: Icons.error),
                                                  ),
                                                ),

                                                // Image.network(
                                                //     "https://miro.medium.com/v2/resize:fit:720/format:webp/1*5zs4VM6sWvTRSwT9sAl4gg.png")
                                                // Text(
                                                //   "${i + 1}",
                                                //   style: StyleUtility
                                                //       .soraBoldFFFFFTextStyle
                                                //       .copyWith(
                                                //           fontSize: 21.sp),
                                                // ),
                                              )))
                                    ]),
                                  ),
                                  Text(
                                    // "Connector",
                                    category?.categoryName ?? "",
                                    style: StyleUtility
                                        .soraSemiBoldFFFFFTextStyle
                                        .copyWith(
                                            fontSize: 14.sp,
                                            color: category?.active == false
                                                ? ColorUtility.color6B6B6B
                                                : null),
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
                                          "Subscription Range",
                                          style: StyleUtility
                                              .soraRegularFFFFFTextStyle
                                              .copyWith(
                                                  fontSize: 10.sp,
                                                  color: category?.active ==
                                                          false
                                                      ? ColorUtility.color6B6B6B
                                                      : null),
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        Text(
                                          //  "\$100 - \$900",
                                          category?.investmentRange ?? "",
                                          style: StyleUtility
                                              .soraBoldFFFFFTextStyle
                                              .copyWith(
                                                  fontSize: 12.sp,
                                                  color: category?.active ==
                                                          false
                                                      ? ColorUtility.color6B6B6B
                                                      : null),
                                        ),
                                        Divider(
                                          color: ColorUtility.color252526,
                                        ),
                                        Text(
                                          "% Reward",
                                          style: StyleUtility
                                              .soraRegularFFFFFTextStyle
                                              .copyWith(
                                                  fontSize: 10.sp,
                                                  color: category?.active ==
                                                          false
                                                      ? ColorUtility.color6B6B6B
                                                      : null),
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        Text(
                                          // "0.5%",
                                          category?.roi ?? "",
                                          style: StyleUtility
                                              .soraBoldFFFFFTextStyle
                                              .copyWith(
                                                  fontSize: 12.sp,
                                                  color: category?.active ==
                                                          false
                                                      ? ColorUtility.color6B6B6B
                                                      : null),
                                        ),
                                        Divider(
                                          color: ColorUtility.color252526,
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        BoosterWidget(
                                          category: category,
                                          i: 0,
                                        ),
                                        SizedBox(
                                          height: 10.h,
                                        ),
                                        BoosterWidget(
                                          category: category,
                                          i: 1,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            category?.active == false
                                ? Positioned.fill(
                                    child: Material(
                                      color: Colors.transparent,
                                      // Ensures the background remains unchanged
                                      child: InkWell(
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        onTap: () {
                                          if (category?.minAmount != 0) {
                                            Navigator.pop(
                                                context, category?.minAmount);
                                          }
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8.r),
                                            color: Colors.white.withValues(
                                                alpha: 0.1), // Example overlay
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                ImageUtility.lockIcon,
                                                height: 22.h,
                                              ),
                                              SizedBox(
                                                height: 4.h,
                                              ),
                                              Text(
                                                "Unlock",
                                                style: StyleUtility
                                                    .soraBoldFFFFFTextStyle
                                                    .copyWith(
                                                        fontSize:
                                                            TextSizeUtility
                                                                .textSize16.sp),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : SizedBox()
                          ],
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

class BoosterWidget extends StatelessWidget {
  const BoosterWidget({
    super.key,
    required this.category,
    required this.i,
  });

  final RewardCategories? category;
  final int i;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6.sp),
      decoration: BoxDecoration(
          color: ColorUtility.colorB32FFF.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(4.sp)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Booster %",
                style: StyleUtility.soraSemiBoldF00FF26extStyle.copyWith(
                    fontSize: 10.sp,
                    color: category?.active == false
                        ? ColorUtility.color006810
                        : null),
              ),
              Text(
                // "0.55%",
                category?.booster?[i].boosterRoi ?? "",
                style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                    fontSize: 10.sp,
                    color: category?.active == false
                        ? ColorUtility.color6B6B6B
                        : null),
              )
            ],
          ),
          SizedBox(
            height: 5.sp,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "% Reward After ${category?.booster?[i].referral?? ""}st Referral",
                style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                    fontSize: 5.sp,
                    color: category?.active == false
                        ? ColorUtility.color6B6B6B
                        : null),
              ),

              // SizedBox(
              //   width: 20.w,
              // ),

              Text(
                "On Same or Above",
                style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                    fontSize: 5.sp,
                    color: category?.active == false
                        ? ColorUtility.color6B6B6B
                        : null),
              )
            ],
          ),
        ],
      ),
    );
  }
}
