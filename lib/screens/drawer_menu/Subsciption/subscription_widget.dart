import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/my_subscription_plan.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/Subsciption/subscription_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/snakbar_toast.dart';

Widget subscriptionWidget(
    SubscriptionController controller, List<MyplanSubscription> packageList) {
  return Obx(() => packageList.isEmpty
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            noDataFound(),
            deviceTypeIsIos()
                ? Padding(
                    padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 10.h),
                    child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          text:
                              'To purchase any subscription package, simply visit',
                          style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
                            fontSize: 16.sp,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: ' Stepmint.io ',
                              style:
                                  StyleUtility.ts16white400SoroFBF8FF.copyWith(
                                color: ColorUtility.color5C65E1,
                                fontSize: 16.sp,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () async {
                                  AppLogger.logD("Tapped");
                                  await Clipboard.setData(
                                      ClipboardData(text: "StepMint.io"));
                                  showToast("Copied StepMint.io",
                                      color: Colors.green);
                                },
                            ),
                            TextSpan(
                              text: 'and make your selection.',
                              style:
                                  StyleUtility.ts16white400SoroFBF8FF.copyWith(
                                fontSize: 16.sp,
                              ),
                            ),
                          ],
                        )),
                  )
                : const SizedBox(),
          ],
        )
      : SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              border: Border.all(
                  color: ColorUtility.colorFFFFF.withOpacity(0.50), width: 0.2),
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
                            errorWidget: (context, url, error) => const Icon(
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
                              mySubscriptionModel.freeSignup
                                  ? ""
                                  : deviceTypeIsIos()
                                      ? mySubscriptionModel.priceUSD
                                      : '\$${mySubscriptionModel.priceUSD}'),

                          mySubscriptionModel.freeSignup
                              ? const SizedBox()
                              : Padding(
                                  padding: EdgeInsets.only(top: 8.h),
                                  child: commanDataContainerSubscription(
                                      "NFT ID", mySubscriptionModel.uniqueId),
                                ),
                          //  sizedboxheight(8.h),
                          mySubscriptionModel.freeSignup
                              ? const SizedBox()
                              : Padding(
                                  padding: EdgeInsets.only(top: 8.h),
                                  child: commanDataContainerSubscription(
                                      "Price",
                                      "${mySubscriptionModel.priceMNT} MNT"),
                                ),
                          sizedboxheight(8.h),
                          commanDataContainerSubscription('Capacity (Steps)',
                              (capacity1.toInt()).toString()),
                          sizedboxheight(8.h),
                          commanDataContainerSubscription(
                              "Validity", mySubscriptionModel.expiryDate),
                          //  sizedboxheight(8.h),

                          mySubscriptionModel.freeSignup
                              ? const SizedBox()
                              : Padding(
                                  padding: EdgeInsets.only(top: 8.h),
                                  child: commanDataContainerSubscription(
                                      "NFT Number ",
                                      "${mySubscriptionModel.packagePlanId}")),
                          // sizedboxheight(8.h),
                          // commanDataContainerSubscription("Reward Earned",
                          //     "${mySubscriptionModel.totalRewardEarnedOnNft} MNT"),
                          sizedboxheight(8.h),

                          commanDataContainerSubscription(
                              "Per Day Reward",
                              mySubscriptionModel.freeSignup
                                  ? "${mySubscriptionModel.rewardPercent} MNT"
                                  : "upto ${mySubscriptionModel.rewardPercent}%"),

                          mySubscriptionModel.freeSignup
                              ? Padding(
                                  padding: EdgeInsets.only(top: 8.h),
                                  child: commanDataContainerSubscription(
                                      "Loyalty Bonus",
                                      "${mySubscriptionModel.loyaltyBonusPercent}"),
                                )
                              : const SizedBox(),

                          mySubscriptionModel.freeSignup
                              ? Padding(
                                  padding: EdgeInsets.only(top: 8.h),
                                  child: CustomButton(
                                      buttonType: mySubscriptionModel
                                          .viewMinTrx1BtnType,
                                      buttonText: "Review Terms",
                                      onTap: () {
                                        Routes
                                            .subscriptionTermConditionScreen();
                                      }),
                                )
                              : Container(),

                          mySubscriptionModel.isminted == 1
                              ? Column(
                                  children: [
                                    sizedboxheight(8.h),
                                    commanDataContainerSubscription(
                                        "Minting Status",
                                        mySubscriptionModel.trxHash,
                                        isCopy: true),
                                    // sizedboxheight(12.h),
                                    // noteSubscriptionText(
                                    //     "Note",
                                    //     "NFT minting takes a bit of time to show up in our system. Once it's done, use this Contract Address",
                                    //     "0x8c5b729a01e4fF2Ec19B3C900b227e8885413921",
                                    //     "to bring it in, and put your NFT Number i.e for this Nft its (3) into your Metamask wallet. Thanks for your patience!")
                                  ],
                                )
                              : Container(),
                          sizedboxheight(12.h),
                          deviceTypeIsIos() || mySubscriptionModel.freeSignup
                              ? Container()
                              : CustomButton(
                                  buttonType:
                                      mySubscriptionModel.viewMinTrx1BtnType,
                                  buttonText:
                                      mySubscriptionModel.viewMinTrx1BtnName,
                                  onTap: () {
                                    controller.viewMintTrxBtnClick(
                                        mySubscriptionModel);
                                  }),
                          deviceTypeIsIos()
                              ? Container()
                              : sizedboxheight(12.h),

                          mySubscriptionModel.freeSignup
                              ? const SizedBox()
                              : CustomButton(
                                  // buttonType: mySubscriptionModel.claimBtn2BtnType,
                                  buttonType: ButtonType.disableType,
                                  buttonText:
                                      mySubscriptionModel.claimBtn2BtnName,
                                  onTap: () {
                                    controller
                                        .claimBtnClick(mySubscriptionModel);
                                  }),

                          mySubscriptionModel.freeSignup
                              ? Container(
                                margin:   EdgeInsets.only(top: 8.h,bottom: 12.h),
                                padding: EdgeInsets.symmetric(horizontal: 14.w),
                                alignment: Alignment.centerLeft,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Note:",
                                      style: StyleUtility.ts14white400Soro
                                          .copyWith(color: ColorUtility.colorFC2E2E,
                                        // fontSize: TextSizeUtility.textSize16.sp,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),


                                    Text(
                                      "WhatsApp verification is essential for free signup users to avail their step rewards. You can verify your whatsApp number in the profile section.",
                                      style: StyleUtility.ts14white400Soro
                                          .copyWith(color: ColorUtility.colorDBDBDB,
                                       // fontSize: TextSizeUtility.textSize16.sp,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                  ],
                                ),
                              )
                              : const SizedBox(),
                          // CustomButton(
                          //     buttonType: mySubscriptionModel.viewTrxBtnType,
                          //     buttonText: "View Mint Trx",
                          //     onTap: () {
                          //       controller.claimBtnClick(mySubscriptionModel);
                          //     }),
                          // sizedboxheight(12.h),
                          // mySubscriptionModel.isminted == 0
                          //     ? CustomButton(
                          //         buttonText: "Claim",
                          //         onTap: () {
                          //           controller
                          //               .claimBtnClick(mySubscriptionModel);
                          //         })
                          //     : Container(),

                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ));
}

Widget commanDataContainerSubscription(String firstText, String secondText,
    {bool isCopy = false}) {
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
        Text(
          firstText,
          style: StyleUtility.ts14white400Soro
              .copyWith(color: ColorUtility.colorDBDBDB),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                isCopy ? getFormattedText(secondText) : secondText,
                style: StyleUtility.ts14white400Soro
                    .copyWith(color: ColorUtility.colorDBDBDB),
              ),
              !isCopy
                  ? Container()
                  : Container(
                      margin: EdgeInsets.only(left: 5.w),
                      child: GestureDetector(
                          onTap: () async {
                            await Clipboard.setData(
                                ClipboardData(text: secondText));
                            showToast("Copied $secondText",
                                color: Colors.green);
                            // copied successfully
                          },
                          child: Icon(
                            Icons.copy,
                            size: 18.sp,
                            color: ColorUtility.colorFFFFF,
                          )),
                    )
            ],
          ),
        ),
      ],
    ),
  );
}

Widget noteSubscriptionText(
    String title, String text1, String address, String text2) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "$title : ",
        style: StyleUtility.ts14white400Soro.copyWith(height: 0.9),
      ),
      Expanded(
          child: RichText(
        text: TextSpan(
          style: StyleUtility.ts12white300Soro,
          children: [
            TextSpan(text: text1),
            const TextSpan(text: " 0x8c....3921 "),
            WidgetSpan(
              child: InkWell(
                onTap: () async {
                  await Clipboard.setData(ClipboardData(text: address));
                  showToast("Copied $address", color: Colors.green);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                  child: Icon(
                    Icons.copy,
                    size: 16.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            TextSpan(text: text2),
          ],
        ),
      )),
    ],
  );
}
