import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/matching_bonus/business_expiry/business_expiry_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

class BusinessList extends StatelessWidget {
  final BusinessExpiryController controller;

  const BusinessList({
    super.key,
    required this.controller,
  });

  //()
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return controller.isLoading.value
          ? SizedBox(height: 500.h, child: circleProgressIndCustom())
          : controller.businessList.isEmpty
              ? SizedBox(height: 500.h, child: noDataFound(topPadding: 20.h))
              : ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.businessList.length,
                  itemBuilder: (context, index) {
                    var business = controller.businessList[index];
                    return Container(
                      padding: EdgeInsets.all(8.0),
                      margin: EdgeInsets.only(top: 20.0),
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.2)),
                          borderRadius: BorderRadius.circular(8.0),
                          gradient: LinearGradient(
                              colors: ColorUtility.borderButtonColor)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Effective from",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.color999999,
                                              fontSize: TextSizeUtility
                                                  .textSize12.sp),
                                    ),
                                    Text(
                                      business.purchaseDate ?? "",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.colorFBF8FF,
                                              fontSize: TextSizeUtility
                                                  .textSize14.sp),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Expiry date",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.color999999,
                                              fontSize: TextSizeUtility
                                                  .textSize12.sp),
                                    ),
                                    Text(
                                      business.expiryDate ?? "",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.colorFBF8FF,
                                              fontSize: TextSizeUtility
                                                  .textSize14.sp),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Divider(
                              color: ColorUtility.color999999
                                  .withValues(alpha: 0.20)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Amount",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.color999999,
                                        fontSize:
                                            TextSizeUtility.textSize12.sp),
                              ),
                              Text(
                                "\$${business.remainingAmount ?? ""}",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.colorFBF8FF,
                                        fontSize:
                                            TextSizeUtility.textSize14.sp),
                              )
                            ],
                          )
                        ],
                      ),
                    );
                  },
                );
    });
  }
}
