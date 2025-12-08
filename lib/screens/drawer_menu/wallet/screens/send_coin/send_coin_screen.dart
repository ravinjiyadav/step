import 'package:flutter/gestures.dart' show TapGestureRecognizer;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/send_coin/send_coin_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/send_coin/widgets/max_text_field.dart';
import 'package:step_app/screens/drawer_menu/withdraw/custom_count_down_widget.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/checkbox.dart';
import 'package:step_app/widgets/custom_html_widget.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/textfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class SendCoinScreen extends StatelessWidget {
  SendCoinScreen({super.key});

  final SendCoinController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
        backgroundColor: ColorUtility.bgColor,
        appBar: appbarOnlyTitleCenter(
          "Send",
          centerTitle: false,
          isBackBtnShow: true,
        ),
        body: SafeArea(
          child: Obx(
            () => controller.isLoading.value
                ? circleProgressIndCustom()
                : SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Container(
                        margin: EdgeInsets.only(top: 24.h),
                        child: Form(
                          key: controller.formKey,
                          child: Container(
                            width: getWidth(),
                            padding: EdgeInsets.all(10.w),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.w),
                              gradient: LinearGradient(
                                colors: ColorUtility.borderButtonColor,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 10.h),
                                Text(
                                  "From ${controller.getWalletName()}",
                                  style: StyleUtility.soraBoldFBF8FFTextStyle
                                      .copyWith(fontSize: 22.sp),
                                ),

                                SizedBox(height: 25.h),

                                SimpleTextField(
                                  controller: controller.addressController,
                                  hintText: AppStrings.hintEnterWalletAddress,
                                  inputTextHeader: "Wallet Address",
                                  validators: validateWalletAddress,
                                ),

                                SizedBox(height: 22.h),

                                MaxTextField(
                                  headingPrefixTitle:
                                      CommonMethod.deviceTypeIsIos()
                                      ? AppStrings.coinName
                                      : "Amount",
                                  headingSuffixTitle:
                                      "Balance: ${controller.balanceAvailable.value} ${AppStrings.coinName}",
                                  amountController: controller.amountController,
                                  onMaxClick: () {

                                    AppLogger.logD("Balance is ${apiPeramDouble(controller.balanceAvailable.value,)}");
                                    AppLogger.logD("limit is ${apiPeramInt(
                                      controller
                                          .walletInfo
                                          .value
                                          .maxTransferLimit,
                                    )}");
                                    if (apiPeramDouble(
                                          controller.balanceAvailable.value,
                                        ) <=
                                        0) {
                                      controller.amountController.clear();
                                      return;
                                    } else if (apiPeramDouble(
                                          controller.balanceAvailable.value,
                                        ) >=
                                        apiPeramInt(
                                          controller
                                              .walletInfo
                                              .value
                                              .maxTransferLimit,
                                        )
                                    ) {
                                      controller.amountController.text =
                                          "${apiPeramInt(controller.walletInfo.value.maxTransferLimit)}";
                                    } else {
                                      controller.amountController.text =
                                          controller.balanceAvailable.value;
                                    }

                                    controller.calculateReceived(
                                      controller.amountController.text,
                                    );
                                  },

                                  onChange: (value) {
                                    controller.calculateReceived(value);
                                  },
                                ),

                                SizedBox(height: 15.h),

                                text(
                                  "Transfer Fee ${controller.walletInfo.value.settingTransferFee ?? ""} %",
                                ),

                                SizedBox(height: 5.h),
                                Obx(
                                  () => text(
                                    "Receiver will get : ${controller.receivedAmount.value} ${AppStrings.coinName}",
                                  ),
                                ),

                                SizedBox(height: 7.h),

                                SizedBox(height: 10.h),

                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    checkboxCustom(controller.termCondCheckBox),
                                    SizedBox(width: 2.w),
                                    Expanded(
                                      child: RichText(
                                        textAlign: TextAlign.start,
                                        text: TextSpan(
                                          text: "I Agree To ",
                                          style: StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                fontSize: TextSizeUtility
                                                    .textSize13
                                                    .sp,
                                              ),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: "Terms & Conditions",
                                              style: StyleUtility
                                                  .soraRegularWhiteTextStyle
                                                  .copyWith(
                                                    fontSize: TextSizeUtility
                                                        .textSize13
                                                        .sp,
                                                    decoration: TextDecoration
                                                        .underline,
                                                    color: ColorUtility
                                                        .color5C65E1,
                                                    decorationColor:
                                                        ColorUtility
                                                            .color5C65E1,
                                                  ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  Routes.termConditionSignupWebViewScreen();
                                                },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    sizedboxWidth(25.w),
                                  ],
                                ),

                                SizedBox(height: 18.h),

                                Obx(
                                  () => CustomButton(
                                    onTap: () {
                                      if (controller
                                              .walletInfo
                                              .value
                                              .showTimer ==
                                          false
                                      &&
                                      controller
                                              .walletInfo
                                              .value
                                              .isTransferAllow ==
                                          true
                                      ) {
                                        controller.sendBtnClick();
                                      }
                                    },
                                    isLoading:
                                        controller.isTransferLoading.value,
                                    buttonText: AppStrings.buttonSend,
                                    buttonType:
                                        controller.walletInfo.value.showTimer ==
                                            true
                                        ||
                                        controller
                                                .walletInfo
                                                .value
                                                .isTransferAllow ==
                                            false
                                        ? ButtonType.disableType
                                        : null,
                                  ),
                                ),

                                SizedBox(height: 10.h),

                                if (controller.walletInfo.value.showTimer ==
                                    true)
                                  Wrap(
                                    children: [
                                      Text(
                                        "Next Transfer Available In : ",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                      ),
                                      CustomCountDownWidget(
                                        endTime:
                                            controller
                                                    .walletInfo
                                                    .value
                                                    .timeDuration !=
                                                null
                                            ? DateTime.parse(
                                                controller
                                                    .walletInfo
                                                    .value
                                                    .timeDuration!,
                                              )
                                            : DateTime.now().add(
                                                Duration(days: 1),
                                              ),
                                        textStyle: TextStyle(
                                          color: Colors.blue,
                                          fontSize:
                                              TextSizeUtility.textSize14.sp,
                                        ),
                                        onEnd: () async {
                                          Get.back();
                                        },
                                      ),
                                    ],
                                  ),
                                SizedBox(height: 10.h),
                                textNote(controller),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

Widget text(text) {
  return Align(
    alignment: Alignment.centerLeft,
    child: Text(
      text,
      style: StyleUtility.ts14white400Soro.copyWith(
        color: ColorUtility.color999999,
      ),
    ),
  );
}

Widget textNote(SendCoinController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        controller.walletInfo.value.note ?? "",
        style: StyleUtility.soraSemiBoldWhiteTextStyle.copyWith(
          fontSize: TextSizeUtility.textSize14.sp,
        ),
      ),

      SizedBox(height: 2.h),
      CustomHtmlWidget(
        data: controller.walletInfo.value.transferLimitMsg ?? "",
      ),
    ],
  );
}
