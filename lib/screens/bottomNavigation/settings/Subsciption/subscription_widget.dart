import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:step_app/models/my_subscription_plan.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/screens/bottomNavigation/settings/Subsciption/subscription_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';

Widget subscriptionWidget(
    SubscriptionController controller, List<MyplanSubscription> packageList) {
  return Obx(() => Expanded(
      child: packageList.isEmpty
          ? noDataFound()
          : SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: ColorUtility.colorFFFFF.withOpacity(0.50),
                      width: 0.2),
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  runSpacing: 15.h,
                  spacing: 10.w,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  children:
                      packageList.map((MyplanSubscription mySubscriptionModel) {
                    var capacity1 = double.parse(mySubscriptionModel.capacity);

                    return Container(
                      width: getWidth(),
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                          color: ColorUtility.bgColor,
                          border: Border.all(
                              color: ColorUtility.colorFFFFF.withOpacity(0.10)),
                          gradient: LinearGradient(
                              colors: ColorUtility.borderButtonColor),
                          borderRadius: borderRadiuscircular(8.r)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: getWidth(),
                            height: 200.h,
                            decoration: BoxDecoration(
                                border: borderCustom(),
                                gradient: LinearGradient(
                                    colors: ColorUtility.borderColor30opacity),
                                borderRadius: borderRadiuscircular(6.r)),
                            child: CachedNetworkImage(
                                width: getWidth(0.443),
                                height: getHeight(0.17),
                                fit: BoxFit.contain,
                                placeholder: (context, url) => const Center(
                                    child: CircularProgressIndicator()),
                                errorWidget: (context, url, error) =>
                                    const Icon(
                                      Icons.error,
                                      color: Colors.grey,
                                      size: 40,
                                    ),
                                imageUrl: DioAPI.imageBaseURLNft +
                                    mySubscriptionModel.image),
                          ),
                          sizedboxheight(20.0),
                          Column(
                            children: [
                              commanDataContainerSubscription(
                                  mySubscriptionModel.name,
                                  '\$${mySubscriptionModel.priceUSD}'),
                              sizedboxheight(8.h),
                              commanDataContainerSubscription("Unique NFT id",
                                  mySubscriptionModel.uniqueId),
                              sizedboxheight(8.h),
                              commanDataContainerSubscription("price",
                                  "${mySubscriptionModel.priceMNT}MNT"),
                              sizedboxheight(8.h),
                              commanDataContainerSubscription('Capacity(Steps)',
                                  (capacity1.toInt()).toString()),
                              sizedboxheight(8.h),
                              commanDataContainerSubscription(
                                  "Validity", mySubscriptionModel.expiryDate),
                              sizedboxheight(8.h),
                              commanDataContainerSubscription("Per Day Reward",
                                  "${mySubscriptionModel.rewardPercent}%"),
                              sizedboxheight(8.h),
                              commanDataContainerSubscription(
                                  "Per Month Reward",
                                  "${mySubscriptionModel.perMonthReward}%"),
                              sizedboxheight(8.h),
                              CustomButton(
                                  buttonText: "Claim",
                                  onTap: () {
                                    controller
                                        .claimBtnClick(mySubscriptionModel);
                                  })
                            ],
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            )));
}

Widget commanDataContainerSubscription(firstText, secondText) {
  return Container(
    padding: EdgeInsets.all(14.w),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(
            color: ColorUtility.colorFFFFF.withOpacity(0.50), width: 0.2),
        gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
            child: Text(
          firstText,
          style: StyleUtility.ts14white400Soro
              .copyWith(color: ColorUtility.colorDBDBDB),
        )),
        Text(
          secondText,
          style: StyleUtility.ts14white400Soro
              .copyWith(color: ColorUtility.colorDBDBDB),
        ),
      ],
    ),
  );
}
