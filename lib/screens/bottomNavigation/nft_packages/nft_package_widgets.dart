// ---- tab -----

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:step_app/screens/bottomNavigation/nft_packages/nft_package_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

mixin NFTWidgets {
  Widget tabViewWidgetNFT(NftPackagesController controller) {
    return Obx(
      () => Wrap(
        alignment: WrapAlignment.spaceBetween,
        runSpacing: 8.h,
        spacing: 10.w,
        crossAxisAlignment: WrapCrossAlignment.end,
        children: controller.packageList
            .map((element) => Container(
                  width: getWidth(0.44),
                  height: 300,
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                      color: ColorUtility.bgColor,
                      borderRadius: borderRadiuscircular(8.r)),
                  child: Column(
                    children: [
                      Container(
                        height: 106.h,
                        decoration: BoxDecoration(
                            borderRadius: borderRadiuscircular(6.r)),
                        child: Image.asset(
                          ImageUtility.privacyPolicyCardImage,
                          fit: BoxFit.fill,
                        ),
                      ),
                      sizedboxheight(8.0),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Walker',
                                style: StyleUtility.ts15white600SoroFBF8FF,
                              ),
                              Text(
                                '\$ 100',
                                style: StyleUtility.ts14white400Soro,
                              ),
                            ],
                          ),
                          sizedboxheight(4.h),
                          textWidgetWithPlusIcon("Capacity in km : 5"),
                          sizedboxheight(4.h),
                          textWidgetWithPlusIcon("Per day reward : 1.00%"),
                          sizedboxheight(4.h),
                          textWidgetWithPlusIcon("Per month reward : 30%"),
                          sizedboxheight(4.h),
                          textWidgetWithPlusIcon(
                              "Supply of NFTs in PHASE 1 : 4,000"),
                          sizedboxheight(15.h),
                          CustomButton(buttonText: "Buy")
                        ],
                      )
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }
}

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
          color: isCurrentTab ? ColorUtility.whiteColor : ColorUtility.bgColor,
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

// ---- Tab view widget
// Widget tabViewWidgetNFT() {
//   return Container();
// }

Widget textWidgetWithPlusIcon(String text) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        '+',
        style: TextStyle(color: Colors.blue, fontSize: 15.sp),
      ),
      sizedboxWidth(6.w),
      Expanded(
        child: Text(
          text,
          style: StyleUtility.ts12white300Soro,
        ),
      )
    ],
  );
}
