// ignore_for_file: unnecessary_string_interpolations

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/my_subscription_plan.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/subsciption/nft_box_subscription_page.dart';
import 'package:step_app/screens/drawer_menu/subsciption/subscription_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';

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
                                  // AppNotifier.showSuccessSnackBar(
                                  //     message: "Copied StepMint.io");
                                  AppNotifier.showSuccessSnackBar(
                                      message:
                                          AppStrings.toastCopiedStepMintIo);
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
      : Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    NftBoxSubscriptionPage(controller: controller),
                    Container(
                      padding: EdgeInsets.all(6.w),
                      decoration: BoxDecoration(boxShadow: const [
                        BoxShadow(
                          color: ColorUtility.color000000,
                          spreadRadius: 0,
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ], borderRadius: borderRadiuscircular(8.r)),
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        runSpacing: 15.h,
                        spacing: 10.w,
                        crossAxisAlignment: WrapCrossAlignment.end,
                        children: packageList
                            .map((MyplanSubscription mySubscriptionModel) {
                          var capacity1 =
                              double.parse(mySubscriptionModel.capacity);

                          int differenceInDays = controller
                              .getRemainingDays(mySubscriptionModel.expiryDate);

                          int activeRemainingDays = controller
                              .getRemainingDays(mySubscriptionModel.startDate);

                          return Container(
                            width: getWidth(),
                            decoration: BoxDecoration(
                                color: ColorUtility.bgColor,
                                gradient: LinearGradient(
                                    colors: ColorUtility.borderButtonColor),
                                borderRadius: borderRadiuscircular(6.r)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: 20.w,
                                    ),
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10.w, vertical: 3.h),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                topRight: Radius.circular(12.w),
                                                bottomLeft:
                                                    Radius.circular(12.w),
                                              ),
                                              gradient: mySubscriptionModel
                                                          .isRenewed ==
                                                      true
                                                  ? LinearGradient(colors: [
                                                      Colors.green,
                                                      ColorUtility.color20CA3B
                                                          .withValues(
                                                              alpha: 0.50),
                                                    ])
                                                  : mySubscriptionModel
                                                                  .nearExpiry ==
                                                              true ||
                                                          mySubscriptionModel
                                                                  .isExpired ==
                                                              true
                                                      ? LinearGradient(colors: [
                                                          ColorUtility
                                                              .colorFC2E2E
                                                              .withValues(
                                                                  alpha: 0.50),
                                                          ColorUtility
                                                              .colorFC2E2E
                                                              .withValues(
                                                                  alpha: 0.50),
                                                        ])
                                                      : LinearGradient(
                                                          // colors: ColorUtility.blueGradientColor
                                                          colors: ColorUtility
                                                              .greenButtonColor)),
                                          child: Text(
                                            mySubscriptionModel.isRenewed ==
                                                    true
                                                ? "Renewed"
                                                : mySubscriptionModel
                                                            .isExpired ==
                                                        true
                                                    ? "Expired"
                                                    : mySubscriptionModel
                                                                .nearExpiry ==
                                                            true
                                                        ? differenceInDays == 0
                                                            ? "Expire Today"
                                                            : "Expire in ${differenceInDays.toString()} Days"
                                                        : "Subscribed",
                                            style: StyleUtility
                                                .soraBoldFFFFFTextStyle
                                                .copyWith(fontSize: 12.sp),
                                          )),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 16.w),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 152.w,
                                        height: 106.h,
                                        padding: EdgeInsets.all(8.w),
                                        decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                                colors: ColorUtility
                                                    .borderColor30opacity),
                                            borderRadius:
                                                borderRadiuscircular(6.r)),
                                        child: CachedNetworkImage(
                                            width: 152.w,
                                            height: getHeight(0.17),
                                            fit: BoxFit.contain,
                                            placeholder: (context, url) =>
                                                const Center(
                                                    child:
                                                        CircularProgressIndicator()),
                                            errorWidget:
                                                (context, url, error) =>
                                                    const Icon(
                                                      Icons.error,
                                                      color: Colors.grey,
                                                      size: 40,
                                                    ),
                                            imageUrl:
                                                ApiEndPoint.imageBaseURLNft +
                                                    mySubscriptionModel.image),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(left: 8.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                mySubscriptionModel.name,
                                                style: StyleUtility
                                                    .soraSemiBoldFBF8FFTextStyle
                                                    .copyWith(fontSize: 14.sp),
                                              ),
                                              SizedBox(
                                                height: 8.h,
                                              ),
                                              mySubscriptionModel.freeSignup
                                                  ? SizedBox()
                                                  : Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Text(
                                                              "Price : ",
                                                              style: StyleUtility
                                                                  .soraSemiBoldFBF8FFTextStyle
                                                                  .copyWith(
                                                                      fontSize:
                                                                          14.sp,
                                                                      color: ColorUtility
                                                                          .colorD0D0D0
                                                                          .withValues(
                                                                              alpha: 0.50)),
                                                            ),
                                                            Text(
                                                              deviceTypeIsIos()
                                                                  ? mySubscriptionModel
                                                                      .priceUSD
                                                                  : '\$${mySubscriptionModel.priceUSD}',
                                                              style: StyleUtility
                                                                  .soraSemiBoldFBF8FFTextStyle
                                                                  .copyWith(
                                                                      fontSize:
                                                                          14.sp,
                                                                      color: ColorUtility
                                                                          .colorD0D0D0),
                                                            )
                                                          ],
                                                        ),
                                                        SizedBox(
                                                          height: 8.h,
                                                        ),
                                                      ],
                                                    ),
                                              Row(
                                                children: [
                                                  Text(
                                                    "Validity : ",
                                                    style: StyleUtility
                                                        .soraSemiBoldFBF8FFTextStyle
                                                        .copyWith(
                                                            fontSize: 14.sp,
                                                            color: ColorUtility
                                                                .colorD0D0D0
                                                                .withValues(
                                                                    alpha:
                                                                        0.50)),
                                                  ),
                                                  Text(
                                                    mySubscriptionModel
                                                            .freeSignup
                                                        ? "1 Month"
                                                        : "1 Year",
                                                    style: StyleUtility
                                                        .soraSemiBoldFBF8FFTextStyle
                                                        .copyWith(
                                                            fontSize: 14.sp,
                                                            color: ColorUtility
                                                                .colorD0D0D0),
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                ),
                                Theme(
                                  data: Theme.of(Get.context!).copyWith(
                                      dividerColor: Colors.transparent),
                                  child: Container(
                                    margin: EdgeInsets.all(14.w),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.sp),
                                      gradient: LinearGradient(
                                        colors: [
                                          ColorUtility.color41A2AA
                                              .withValues(alpha: 0.30),
                                          ColorUtility.color410B34
                                              .withValues(alpha: 0.30),
                                        ],
                                      ),
                                    ),
                                    child: ExpansionTile(
                                      collapsedIconColor: Colors.white,
                                      iconColor: Colors.white,
                                      tilePadding: EdgeInsets.symmetric(
                                          horizontal: 30.w),
                                      title: Text(
                                        "View Details",
                                        style: StyleUtility
                                            .soraRegular2F3034TextStyle
                                            .copyWith(
                                                fontSize: TextSizeUtility
                                                    .textSize14.sp,
                                                color:
                                                    ColorUtility.color56E3FF),
                                      ),
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 16.w),
                                          child: Column(
                                            children: [
                                              Divider(
                                                color: ColorUtility.colorFFFFF
                                                    .withValues(alpha: 0.2),
                                              ),
                                              SizedBox(
                                                height: 12.h,
                                              ),
                                              commanDataContainerSubscription(
                                                  mySubscriptionModel.name,
                                                  mySubscriptionModel.freeSignup
                                                      ? ""
                                                      : deviceTypeIsIos()
                                                          ? mySubscriptionModel
                                                              .priceUSD
                                                          : '\$${mySubscriptionModel.priceUSD}'),
                                              mySubscriptionModel.freeSignup
                                                  ? const SizedBox()
                                                  : Padding(
                                                      padding: EdgeInsets.only(
                                                          top: 8.h),
                                                      child:
                                                          commanDataContainerSubscription(
                                                              "NFT ID",
                                                              mySubscriptionModel
                                                                  .uniqueId),
                                                    ),
                                              //  sizedboxheight(8.h),
                                              mySubscriptionModel.freeSignup
                                                  ? const SizedBox()
                                                  : Padding(
                                                      padding: EdgeInsets.only(
                                                          top: 8.h),
                                                      child: commanDataContainerSubscription(
                                                          "Price",
                                                          "${mySubscriptionModel.priceMNT} MNT"),
                                                    ),
                                              sizedboxheight(8.h),
                                              commanDataContainerSubscription(
                                                  'Max Steps',
                                                  (capacity1.toInt())
                                                      .toString()),
                                              sizedboxheight(8.h),
                                              commanDataContainerSubscription(
                                                  "Validity",
                                                  mySubscriptionModel
                                                      .expiryDate),
                                              //  sizedboxheight(8.h),

                                              mySubscriptionModel.isAlpha &&
                                                      activeRemainingDays > 0
                                                  ? Padding(
                                                      padding: EdgeInsets.only(
                                                          top: 8.h),
                                                      child: commanDataContainerSubscription(
                                                          "Active in",
                                                          "$activeRemainingDays Days"),
                                                    )
                                                  : SizedBox(),
                                              sizedboxheight(8.h),

                                              commanDataContainerSubscription(
                                                  "Per Day Reward",
                                                  mySubscriptionModel.freeSignup
                                                      ? "${mySubscriptionModel.rewardPercent} MNT"
                                                      : "upto ${mySubscriptionModel.rewardPercent}%"),

                                              mySubscriptionModel.freeSignup &&
                                                      mySubscriptionModel
                                                              .loyaltyBonusPercent !=
                                                          "0.00%"
                                                  ? Padding(
                                                      padding: EdgeInsets.only(
                                                          top: 8.h),
                                                      child: commanDataContainerSubscription(
                                                          "Loyalty Bonus",
                                                          "${mySubscriptionModel.loyaltyBonusPercent}"),
                                                    )
                                                  : const SizedBox(),

                                              mySubscriptionModel.freeSignup
                                                  ? Padding(
                                                      padding: EdgeInsets.only(
                                                          top: 8.h),
                                                      child: CustomButton(
                                                          buttonType:
                                                              mySubscriptionModel
                                                                  .viewMinTrx1BtnType,
                                                          buttonText: AppStrings
                                                              .buttonReviewTerms,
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
                                                            mySubscriptionModel
                                                                .trxHash,
                                                            isCopy: true),
                                                      ],
                                                    )
                                                  : Container(),
                                              sizedboxheight(12.h),

                                              mySubscriptionModel.message != ""
                                                  ? Container(
                                                      margin: EdgeInsets.only(
                                                          bottom: 12.h),
                                                      child: Text(
                                                        mySubscriptionModel
                                                            .message,
                                                        style: StyleUtility
                                                            .ts14white400Soro
                                                            .copyWith(
                                                          color: ColorUtility
                                                              .colorDBDBDB,
                                                          // fontSize: TextSizeUtility.textSize16.sp,
                                                        ),
                                                        textAlign:
                                                            TextAlign.start,
                                                      ),
                                                    )
                                                  : SizedBox(),

                                              ///////////For Renew
                                              // mySubscriptionModel.nearExpiry == true
                                              //     ? renewNowBtn(mySubscriptionModel)
                                              //     : Container(),

                                              sizedboxheight(12.h),
                                              deviceTypeIsIos() ||
                                                      mySubscriptionModel
                                                          .freeSignup
                                                  ? Container()
                                                  : CustomButton(
                                                      buttonType:
                                                          mySubscriptionModel
                                                              .viewMinTrx1BtnType,
                                                      buttonText:
                                                          mySubscriptionModel
                                                              .viewMinTrx1BtnName,
                                                      onTap: () {
                                                        controller
                                                            .viewMintTrxBtnClick(
                                                                mySubscriptionModel);
                                                      }),
                                              deviceTypeIsIos()
                                                  ? Container()
                                                  : sizedboxheight(12.h),

                                              mySubscriptionModel.freeSignup
                                                  ? const SizedBox()
                                                  : CustomButton(
                                                      // buttonType: mySubscriptionModel.claimBtn2BtnType,
                                                      buttonType: ButtonType
                                                          .disableType,
                                                      buttonText:
                                                          mySubscriptionModel
                                                              .claimBtn2BtnName,
                                                      onTap: () {
                                                        controller.claimBtnClick(
                                                            mySubscriptionModel);
                                                      }),

                                              mySubscriptionModel.freeSignup
                                                  ? Container(
                                                      margin: EdgeInsets.only(
                                                          top: 8.h,
                                                          bottom: 12.h),
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 14.w),
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            "Note:",
                                                            style: StyleUtility
                                                                .ts14white400Soro
                                                                .copyWith(
                                                              color: ColorUtility
                                                                  .colorFC2E2E,
                                                              // fontSize: TextSizeUtility.textSize16.sp,
                                                            ),
                                                            textAlign:
                                                                TextAlign.start,
                                                          ),
                                                          Text(
                                                            "WhatsApp verification is essential for free signup users to avail their step rewards. You can verify your whatsApp number in the profile section.",
                                                            style: StyleUtility
                                                                .ts14white400Soro
                                                                .copyWith(
                                                              color: ColorUtility
                                                                  .colorDBDBDB,
                                                              // fontSize: TextSizeUtility.textSize16.sp,
                                                            ),
                                                            textAlign:
                                                                TextAlign.start,
                                                          ),
                                                        ],
                                                      ),
                                                    )
                                                  : const SizedBox(),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 16.h,
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            !deviceTypeIsIos()
                ? Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    child: CustomButton(
                        buttonText: "Buy New Package + ",
                        onTap: () {
                          Routes.bottomBarScreen(index: 3);
                        }),
                  )
                : SizedBox(),
          ],
        ));
}

Widget renewNowBtn(MyplanSubscription mySubscriptionModel) {
  return GestureDetector(
    onTap: () {
      AppLogger.logD("Id is ${mySubscriptionModel.id}");

      Routes.alphaPackageScreen(mySubscriptionModel.id);
    },
    child: Container(
      alignment: Alignment.center,
      height: 48.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r), color: Colors.green),
      child: Text(
        "Renew Now",
        style: StyleUtility.soraSemiBoldFBF8FFTextStyle
            .copyWith(fontSize: 16.sp, color: ColorUtility.colorFBF8FF),
      ),
    ),
  );
}

Widget commanDataContainerSubscription(String firstText, String secondText,
    {bool isCopy = false}) {
  return Container(
    padding: EdgeInsets.all(14.w),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(
            color: ColorUtility.colorFFFFF.withValues(alpha: 0.50), width: 0.2),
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
                            // showToast("Copied $secondText",
                            //     color: Colors.green);
                            AppNotifier.showSuccessSnackBar(
                                message:
                                    "${AppStrings.toastCopied} $secondText");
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
                  // showToast("Copied $address", color: Colors.green);
                  AppNotifier.showSuccessSnackBar(
                      message: "${AppStrings.toastCopied} $address");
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
