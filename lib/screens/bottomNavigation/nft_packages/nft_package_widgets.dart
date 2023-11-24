// ---- tab -----

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:step_app/models/nftpackage_model.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/nft_packages/nft_package_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';

mixin NFTWidgets {
  // ----- Tab
  Widget tabbarCustomNFT(NftPackagesController controller) {
    return Container(
      width: getWidth(),
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      height: 32.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          tabWidgetNFT(controller, 0, 'Basic'),
          tabWidgetNFT(controller, 1, 'Limited Edition')
        ],
      ),
    );
  }

  Widget tabWidgetNFT(
      NftPackagesController controller, int tabIndex, String title) {
    bool isCurrentTab = controller.tabCurrentIndex.value == tabIndex;
    return InkWell(
      onTap: () {
        controller.tabCurrentIndex.value = tabIndex;
        // controller.getPriceprizeWinnerApi(
        //     tabIndex, controller.filterCurrentBtnValue.value);
      },
      child: Container(
        width: getWidth(0.44),
        decoration: BoxDecoration(
            color:
                isCurrentTab ? ColorUtility.whiteColor : ColorUtility.bgColor,
            borderRadius: borderRadiuscircular(4.r)),
        child: Center(
          child: Text(
            title,
            style: StyleUtility.ts14white400Soro.copyWith(
                color: isCurrentTab
                    ? ColorUtility.color0D0D0E
                    : ColorUtility.colorDBDBDB),
          ),
        ),
      ),
    );
  }

// --- tabview
  Widget tabViewWidgetNFT(List<NftPackageModel> packageList) {
    return Obx(
      () => Expanded(
        child: packageList.isEmpty
            ? noDataFound()
            : SingleChildScrollView(
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  runSpacing: 8.h,
                  spacing: 10.w,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  children: packageList
                      .map((NftPackageModel nftPackageModel) => InkWell(
                            onTap: () {
                              Routes.nftDetailScreen();
                            },
                            child: Container(
                              width: getWidth(0.44),
                              // height: 300,
                              padding: EdgeInsets.all(8.w),
                              decoration: BoxDecoration(
                                  color: ColorUtility.bgColor,
                                  borderRadius: borderRadiuscircular(8.r)),
                              child: Column(
                                children: [
                                  Container(
                                      width: getWidth(0.44),
                                      height: 106.h,
                                      decoration: BoxDecoration(
                                          border: borderCustom(),
                                          borderRadius:
                                              borderRadiuscircular(6.r)),
                                      child: cachedNetworkImageCustom(
                                          nftPackageModel.image)),
                                  sizedboxheight(10.0),
                                  Column(
                                    children: [
                                      SizedBox(
                                        width: getWidth(0.44),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                nftPackageModel.name,
                                                style: StyleUtility
                                                    .ts15white600SoroFBF8FF
                                                    .copyWith(fontSize: 12.sp),
                                              ),
                                            ),
                                            Text(
                                              '\$${nftPackageModel.price}',
                                              style: StyleUtility
                                                  .ts14white400Soro
                                                  .copyWith(fontSize: 12.sp),
                                            ),
                                          ],
                                        ),
                                      ),

                                    ),
                                    sizedboxheight(4.h),
                                    titleValueRowWidget("Remaining",
                                        nftPackageModel.remaining.toString()),
                                    titleValueRowWidget(
                                        nftPackageModel.purchased
                                            ? "Expire"
                                            : "Validity",
                                        nftPackageModel.expireDate),
                                    sizedboxheight(12.h),
                                    CustomButton(
                                      buttonText: nftPackageModel.purchased
                                          ? "Subscribed"
                                          : "Buy",
                                      width: getWidth(0.4),
                                      height: 30.h,
                                      fontsize: 12.sp,
                                      borderRadius: 4.r,
                                      onTap: () {
                                        Routes.settingScreen();
                                      },
                                    )
                                  ],
                                )
                              ],

                                      sizedboxheight(4.h),
                                      titleValueRowWidget("Remaining",
                                          nftPackageModel.remaining.toString()),
                                      titleValueRowWidget("Expire Date",
                                          nftPackageModel.expireDate),
                                      sizedboxheight(12.h),
                                      CustomButton(
                                        buttonText: nftPackageModel.purchased
                                            ? "Subscribed"
                                            : "Buy",
                                        width: getWidth(0.4),
                                        height: 30.h,
                                        fontsize: 12.sp,
                                        borderRadius: 4.r,
                                        onTap: () {
                                          Routes.settingScreen();
                                        },
                                      )
                                    ],
                                  )
                                ],
                              ),

                            ),
                          ))
                      .toList(),
                ),
              ),
      ),
    );
  }
}
