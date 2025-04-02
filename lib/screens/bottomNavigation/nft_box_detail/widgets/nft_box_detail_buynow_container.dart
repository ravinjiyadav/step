import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/widgets/nft_box_detail_single_category.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class NftBoxDetailBuynowContainer extends StatelessWidget {
  const NftBoxDetailBuynowContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
            border: Border.all(color: ColorUtility.color434343, width: 0.91),
            borderRadius: BorderRadius.circular(11),
            boxShadow: [
              BoxShadow(color: ColorUtility.color000000.withValues(alpha: 0.10))
            ],
            color: ColorUtility.color000000.withValues(alpha: 0.10)),
        child: Column(
          children: [
            NftBoxDetailSingleCategory(
                title: "Category", subTitle: "Connector"),
            NftBoxDetailSingleCategory(title: "Valid Till", subTitle: "1 Year"),
            NftBoxDetailSingleCategory(
                title: "Per Day Reward", subTitle: "Up to 0.5%"),
            NftBoxDetailSingleCategory(
                title: "Expire On", subTitle: "25-Mar-2026"),
            InkWell(
              onTap: () {
                Routes.nftboxScreen();
              },
              child: NftBoxDetailSingleCategory(
                title: "Add More Amount",
                subTitle: "",
              ),
            ),
            CustomButton(
              buttonText: "Buy now",
              height: 36.h,
            )
          ],
        ));
  }
}
