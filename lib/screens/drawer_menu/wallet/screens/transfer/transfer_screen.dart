import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_widget.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/widgets/business_transfer_list_view.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';

import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/checkbox.dart';
import 'package:step_app/widgets/no_data_found.dart';

class TransferScreen extends StatefulWidget {
  TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final TransferController controller = Get.find();

  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent &&
          !controller.isLoading.value) {
        controller.fetchTransferHistory(); // Step History
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    final TransferController controller = Get.find();
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Transfer",
            centerTitle: false, isBackBtnShow: true),
        body: SafeArea(
            child: Obx(() => controller.isLoading.value
                ? circleProgressIndCustom()
                : SingleChildScrollView(
              controller: scrollController,

              child: Padding(
                        padding: EdgeInsets.all(8.w),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 20.h,
                              ),
                              Form(
                                key: controller.formKey,
                                child: Container(
                                    width: getWidth(),
                                    padding: EdgeInsets.all(10.w),
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: ColorUtility.colorFFFFF
                                                .withValues(
                                              alpha: 0.2,
                                            ),
                                            width: 2.0),
                                        borderRadius:
                                            BorderRadius.circular(12.w),
                                        gradient: LinearGradient(
                                            colors: ColorUtility
                                                .borderButtonColor)),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          Align(
                                            alignment: Alignment.center,
                                            child: Text(
                                              "Business Wallet Transfer",
                                              style: StyleUtility
                                                  .soraBoldFBF8FFTextStyle
                                                  .copyWith(fontSize: 24.sp),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.center,
                                            child: Text(
                                              "Transfer amount in your vesting wallet",
                                              style: StyleUtility
                                                  .ts14white400Soro
                                                  .copyWith(
                                                      color: ColorUtility
                                                          .color999999),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          SizedBox(
                                            height: 25.h,
                                          ),
                                          amountTransferField(controller),
                                          SizedBox(
                                            height: 25.h,
                                          ),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              checkboxCustom(
                                                  controller.termCondCheckBox),
                                              SizedBox(
                                                width: 2.w,
                                              ),
                                              Expanded(
                                                child: RichText(
                                                  textAlign: TextAlign.start,
                                                  text: TextSpan(
                                                    text: "I Agree To ",
                                                    style: StyleUtility
                                                        .soraRegularWhiteTextStyle
                                                        .copyWith(
                                                      fontSize: TextSizeUtility
                                                          .textSize13.sp,
                                                    ),
                                                    children: <TextSpan>[
                                                      TextSpan(
                                                        text:
                                                            "Terms & Conditions",
                                                        style: StyleUtility
                                                            .soraRegularWhiteTextStyle
                                                            .copyWith(
                                                          fontSize:
                                                              TextSizeUtility
                                                                  .textSize13
                                                                  .sp,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                          color: ColorUtility
                                                              .color5C65E1,
                                                          decorationColor:
                                                              ColorUtility
                                                                  .color5C65E1,
                                                        ),
                                                        recognizer:
                                                            TapGestureRecognizer()
                                                              ..onTap = () {
                                                                Routes
                                                                    .termConditionSignupWebViewScreen();
                                                              },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              sizedboxWidth(25.w)
                                            ],
                                          ),
                                          SizedBox(
                                            height: 20.h,
                                          ),
                                          Obx(
                                            () => CustomButton(
                                              onTap: () {
                                                if (controller
                                                    .formKey.currentState!
                                                    .validate()) {
                                                  if (!controller
                                                      .termCondCheckBox.value) {
                                                    AppNotifier.showErrorSnackBar(
                                                        message: AppStrings
                                                            .toastPleaseCheckTermsConditions);
                                                  } else {
                                                    controller.transferAmount();
                                                  }
                                                }
                                              },
                                              isLoading: controller
                                                  .isTransferBtnLoading.value,
                                              buttonText:
                                                  AppStrings.buttonTransfer,
                                            ),
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                controller.businessWalletDetail
                                                        .value.heading ??
                                                    "",
                                                style: StyleUtility
                                                    .soraSemiBoldFBF8FFTextStyle
                                                    .copyWith(fontSize: 14.sp),
                                              ),
                                              SizedBox(
                                                height: 10.h,
                                              ),
                                              Text(
                                                controller.businessWalletDetail
                                                        .value.content ??
                                                    "",
                                                style: StyleUtility
                                                    .ts12white400Soro
                                                    .copyWith(
                                                        color: ColorUtility
                                                            .color999999),
                                              ),
                                            ],
                                          )
                                          // textNote(controller)
                                        ])),
                              ),
                              SizedBox(
                                height: 30.h,
                              ),

                              // Container(
                              //   width: getWidth(),
                              //   padding: EdgeInsets.all(8.sp),
                              //   decoration: BoxDecoration(
                              //       border: Border(
                              //         bottom: BorderSide(
                              //           color: ColorUtility.color999999
                              //               .withValues(alpha: 0.25),
                              //           width: 1.0,
                              //         ),
                              //         top: BorderSide(
                              //           color: ColorUtility.color999999
                              //               .withValues(alpha: 0.25),
                              //           width: 1.0,
                              //         ),
                              //       )),
                              //   child: Text(
                              //     "Transfer History",
                              //     textAlign: TextAlign.center,
                              //     style: StyleUtility.ts16white400SoroFBF8FF,
                              //   ),
                              // ),
                              BusinessTransferListView(controller: controller),



                               ])),
                  ))));
  }
}
