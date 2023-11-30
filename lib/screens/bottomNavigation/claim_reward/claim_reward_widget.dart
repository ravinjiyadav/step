import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/claim_reward_model.dart';
import 'package:step_app/screens/bottomNavigation/claim_reward/claim_reward_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget stepMintTotalStepsClaim(ClaimRewardController controller) {
  return Container(
    padding: EdgeInsets.all(15.w),
    width: getWidth(),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        gradient:
            LinearGradient(colors: ColorUtility.borderButtonColor20opacity)),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sizedboxheight(10),
          Text(
            "${controller.claimRewardData.value.totalsteps} Steps counted",
            style: StyleUtility.ts14white400Soro
                .copyWith(color: ColorUtility.colorE8E8E8),
          ),
          sizedboxheight(10),
          Row(
            children: [
              SizedBox(
                width: getWidth(0.07),
                child: Image.asset(ImageUtility.coinIcon),
              ),
              sizedboxWidth(5),
              Text(
                "${controller.claimRewardData.value.finalReward} MNT",
                style: StyleUtility.ts18white600SoroFBFBFF
                    .copyWith(color: ColorUtility.colorFFFFF),
              )
            ],
          ),
          sizedboxheight(15),
        ],
      ),
    ),
  );
}

Widget stepMintDurationClaim(ClaimRewardController controller) {
  return Container(
      padding: EdgeInsets.all(15.w),
      width: getWidth(),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          gradient:
              LinearGradient(colors: ColorUtility.borderButtonColor20opacity)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: InkWell(
          onTap: () {
            print(controller.claimRewardData.value.totalDuration);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sizedboxheight(10),
              Obx(
                () => Text(
                  "${getHourFromMinute(getDoubleFromString(controller.claimRewardData.value.totalDuration))} / ${getHourFromMinute(getDoubleFromString(controller.claimRewardData.value.maxDuration.toString()))} hour Running",
                  style: StyleUtility.ts14white400Soro
                      .copyWith(color: ColorUtility.colorE8E8E8),
                ),
              ),
              sizedboxheight(10),
              Row(
                children: [
                  SizedBox(
                    width: getWidth(0.07),
                    child: Image.asset(ImageUtility.coinIcon),
                  ),
                  sizedboxWidth(5),
                  Text(
                    "10000 Steps",
                    style: StyleUtility.ts18white600SoroFBFBFF
                        .copyWith(color: ColorUtility.colorFFFFF),
                  )
                ],
              ),
              sizedboxheight(15),
            ],
          ),
          // child: Column(
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: [
          //     sizedboxheight(10),
          //     Text(
          //       "8 hour Steps counted",
          //       style: StyleUtility.ts14white400Soro
          //           .copyWith(color: ColorUtility.colorE8E8E8),
          //     ),
          //     sizedboxheight(10),
          //     Row(
          //       children: [
          //         SizedBox(
          //           width: getWidth(0.07),
          //           child: Image.asset(ImageUtility.coinIcon),
          //         ),
          //         sizedboxWidth(5),
          //         Text(
          //           "${controller.claimRewardData.value.finalReward} MNT",
          //           style: StyleUtility.ts18white600SoroFBFBFF
          //               .copyWith(color: ColorUtility.colorFFFFF),
          //         )
          //       ],
          //     ),
          //     sizedboxheight(15),
          //   ],
          // ),
        ),
      ));
}

Widget nftRewardList(List<ClaimNftRewardListModel> dataList) {
  return dataList.isEmpty
      ? Container()
      : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "You Can Claim",
              style: StyleUtility.ts12white400Soro
                  .copyWith(color: ColorUtility.color999999),
            ),
            sizedboxheight(15),
            ListView.builder(
                itemCount: dataList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, i) {
                  ClaimNftRewardListModel data = dataList[i];
                  return Container(
                    padding: EdgeInsets.all(16.h),
                    margin: EdgeInsets.only(bottom: 10.h),
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: ColorUtility.borderButtonColor),
                        borderRadius: borderRadiuscircular(10.r)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Unique Nft Id",
                              style: StyleUtility.ts12white400Soro
                                  .copyWith(color: ColorUtility.color999999),
                            ),
                            Text(
                              data.uniqueId,
                              style: StyleUtility.ts14white400Soro
                                  .copyWith(color: ColorUtility.colorFBF8FF),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Reward Amount",
                              style: StyleUtility.ts12white400Soro
                                  .copyWith(color: ColorUtility.color999999),
                            ),
                            Text(
                              "${data.calculatedAmount} MNT",
                              style: StyleUtility.ts14white400Soro
                                  .copyWith(color: ColorUtility.colorFBF8FF),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                })
          ],
        );
}
