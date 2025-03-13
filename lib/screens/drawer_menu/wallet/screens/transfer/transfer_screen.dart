import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_widget.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/checkbox.dart';

class TransferScreen extends StatelessWidget {
  const TransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TransferController controller = Get.find();
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Transfer",
            centerTitle: false, isBackBtnShow: true),
        body: SafeArea(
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
                                    color: ColorUtility.colorFFFFF.withValues(
                                      alpha: 0.2,
                                    ),
                                    width: 2.0),
                                borderRadius: BorderRadius.circular(12.w),
                                gradient: LinearGradient(
                                    colors: ColorUtility.borderButtonColor)),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Text(
                                    "Business Wallet Transfer",
                                    style: StyleUtility.soraBoldFBF8FFTextStyle
                                        .copyWith(fontSize: 24.sp),
                                  ),
                                  Text(
                                    "Transfer amount in your vesting wallet",
                                    style: StyleUtility.ts14white400Soro
                                        .copyWith(
                                            color: ColorUtility.color999999),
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
                                    mainAxisAlignment: MainAxisAlignment.start,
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
                                              fontSize:
                                                  TextSizeUtility.textSize13.sp,
                                            ),
                                            children: <TextSpan>[
                                              TextSpan(
                                                text: "Terms & Conditions",
                                                style: StyleUtility
                                                    .soraRegularWhiteTextStyle
                                                    .copyWith(
                                                  fontSize: TextSizeUtility
                                                      .textSize13.sp,
                                                  decoration:
                                                      TextDecoration.underline,
                                                  color:
                                                      ColorUtility.color5C65E1,
                                                  decorationColor:
                                                      ColorUtility.color5C65E1,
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
                                  CustomButton(
                                    onTap: () {
                                      if (!controller.formKey.currentState!
                                          .validate()) {
                                      } else if (!controller
                                          .termCondCheckBox.value) {
                                        AppNotifier.showErrorSnackBar(
                                            message: AppStrings
                                                .toastPleaseCheckTermsConditions);
                                      }
                                    },
                                    // isLoading: controller.isWithdrawLoading.value,
                                    buttonText: AppStrings.buttonTransfer,
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Terms & Condition",
                                        style: StyleUtility
                                            .soraSemiBoldFBF8FFTextStyle
                                            .copyWith(fontSize: 14.sp),
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      Text(
                                        "Note: Withdrawal requests will be approved within 24 to 48 Hours.",
                                        style: StyleUtility.ts12white400Soro
                                            .copyWith(
                                                color:
                                                    ColorUtility.color999999),
                                      ),
                                      Text(
                                        "Daily Withdrawal Limit : 1500 MNT",
                                        style: StyleUtility.ts12white400Soro
                                            .copyWith(
                                                color:
                                                    ColorUtility.color999999),
                                      ),
                                    ],
                                  )
                                  // textNote(controller)
                                ])),
                      )
                    ]))));
  }
}
//
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/logger/app_logger.dart';
// import 'package:step_app/routes/app_routes.dart';
// import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_controller.dart';
// import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_widget.dart';
// import 'package:step_app/utilities/app_notifier.dart';
// import 'package:step_app/utilities/app_strings.dart';
// import 'package:step_app/utilities/color_utility.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/utilities/text_size_utility.dart';
// import 'package:step_app/widgets/appbars/common_appbar.dart';
// import 'package:step_app/widgets/buttons/custom_button.dart';
// import 'package:step_app/widgets/checkbox.dart';
// import 'package:step_app/widgets/no_data_found.dart';
//
// class TransferScreen extends StatelessWidget {
//   TransferScreen({super.key});
//
//   final TransferController controller = Get.find();
//
//   @override
//   Widget build(BuildContext context) {
//     final TransferController controller = Get.find();
//     return Scaffold(
//         appBar: appbarOnlyTitleCenter("Transfer",
//             centerTitle: false, isBackBtnShow: true),
//         body: SafeArea(
//             child: Obx(() => controller.isLoading.value
//                 ? circleProgressIndCustom()
//                 : Padding(
//                     padding: EdgeInsets.all(8.w),
//                     child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           SizedBox(
//                             height: 20.h,
//                           ),
//                           Form(
//                             key: controller.formKey,
//                             child: Container(
//                                 width: getWidth(),
//                                 padding: EdgeInsets.all(10.w),
//                                 decoration: BoxDecoration(
//                                     border: Border.all(
//                                         color:
//                                             ColorUtility.colorFFFFF.withValues(
//                                           alpha: 0.2,
//                                         ),
//                                         width: 2.0),
//                                     borderRadius: BorderRadius.circular(12.w),
//                                     gradient: LinearGradient(
//                                         colors:
//                                             ColorUtility.borderButtonColor)),
//                                 child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       SizedBox(
//                                         height: 10.h,
//                                       ),
//                                       Align(
//                                         alignment: Alignment.center,
//                                         child: Text(
//                                           "Business Wallet Transfer",
//                                           style: StyleUtility
//                                               .soraBoldFBF8FFTextStyle
//                                               .copyWith(fontSize: 24.sp),
//                                           textAlign: TextAlign.center,
//                                         ),
//                                       ),
//                                       Align(
//                                         alignment: Alignment.center,
//                                         child: Text(
//                                           "Transfer amount in your vesting wallet",
//                                           style: StyleUtility.ts14white400Soro
//                                               .copyWith(
//                                                   color:
//                                                       ColorUtility.color999999),
//                                           textAlign: TextAlign.center,
//                                         ),
//                                       ),
//                                       SizedBox(
//                                         height: 25.h,
//                                       ),
//                                       amountTransferField(controller),
//                                       SizedBox(
//                                         height: 25.h,
//                                       ),
//                                       Row(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.center,
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                         children: [
//                                           checkboxCustom(
//                                               controller.termCondCheckBox),
//                                           SizedBox(
//                                             width: 2.w,
//                                           ),
//                                           Expanded(
//                                             child: RichText(
//                                               textAlign: TextAlign.start,
//                                               text: TextSpan(
//                                                 text: "I Agree To ",
//                                                 style: StyleUtility
//                                                     .soraRegularWhiteTextStyle
//                                                     .copyWith(
//                                                   fontSize: TextSizeUtility
//                                                       .textSize13.sp,
//                                                 ),
//                                                 children: <TextSpan>[
//                                                   TextSpan(
//                                                     text: "Terms & Conditions",
//                                                     style: StyleUtility
//                                                         .soraRegularWhiteTextStyle
//                                                         .copyWith(
//                                                       fontSize: TextSizeUtility
//                                                           .textSize13.sp,
//                                                       decoration: TextDecoration
//                                                           .underline,
//                                                       color: ColorUtility
//                                                           .color5C65E1,
//                                                       decorationColor:
//                                                           ColorUtility
//                                                               .color5C65E1,
//                                                     ),
//                                                     recognizer:
//                                                         TapGestureRecognizer()
//                                                           ..onTap = () {
//                                                             Routes
//                                                                 .termConditionSignupWebViewScreen();
//                                                           },
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                           sizedboxWidth(25.w)
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height: 20.h,
//                                       ),
//                                      Obx(() =>  CustomButton(
//                                        onTap: () {
//                                          if (controller.formKey.currentState!
//                                              .validate()) {
//                                            if (!controller
//                                                .termCondCheckBox.value) {
//                                              AppNotifier.showErrorSnackBar(
//                                                  message: AppStrings
//                                                      .toastPleaseCheckTermsConditions);
//                                            } else {
//                                              controller.transferAmount();
//                                            }
//                                          }
//                                        },
//                                        isLoading: controller.isTransferBtnLoading.value,
//                                        buttonText: AppStrings.buttonTransfer,
//                                      ),),
//                                       SizedBox(
//                                         height: 10.h,
//                                       ),
//                                       Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             controller.businessWalletDetail
//                                                     .value.heading ??
//                                                 "",
//                                             style: StyleUtility
//                                                 .soraSemiBoldFBF8FFTextStyle
//                                                 .copyWith(fontSize: 14.sp),
//                                           ),
//                                           SizedBox(
//                                             height: 10.h,
//                                           ),
//                                           Text(
//                                             controller.businessWalletDetail
//                                                     .value.content ??
//                                                 "",
//                                             style: StyleUtility.ts12white400Soro
//                                                 .copyWith(
//                                                     color: ColorUtility
//                                                         .color999999),
//                                           ),
//                                         ],
//                                       )
//                                       // textNote(controller)
//                                     ])),
//                           ),
//
//
//                           Container(
//                             margin: EdgeInsets.only(top: 20.0),
//                             decoration: BoxDecoration(
//                               color: ColorUtility.color151515,
//                               borderRadius: BorderRadius.circular(8.0),
//                             ),
//                             child: Column(
//                               children: [
//                                 Container(
//                                   height: 24.h,
//                                   padding: EdgeInsets.symmetric(
//                                     horizontal: 10.w,
//                                   ),
//                                   alignment: Alignment.center,
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.only(
//                                         topRight: Radius.circular(8.w),
//                                         topLeft: Radius.circular(8.w),
//                                       ),
//                                       gradient: LinearGradient(
//                                           colors: ColorUtility.borderColor30opacity)),
//                                   child: Row(
//                                     children: [
//                                       Text(
//                                         "Type ",
//                                         style: StyleUtility.soraRegular999999TextStyle
//                                             .copyWith(fontSize: TextSizeUtility.textSize10.sp),
//                                       ),
//                                       SizedBox(
//                                         width: 7.w,
//                                       ),
//                                       Text(
//                                         "Transfer",
//                                         style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
//                                             color: ColorUtility.colorFBF8FF,
//                                             fontSize: TextSizeUtility.textSize10.sp),
//                                       )
//                                     ],
//                                   ),
//                                 ),
//
//                                 Padding(
//                                   padding: EdgeInsets.only(right: 8.w, bottom: 8.w, left: 8.w),
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             "Transfer Date",
//                                             style: StyleUtility.soraRegular999999TextStyle
//                                                 .copyWith(
//                                                 fontSize: TextSizeUtility.textSize10.sp),
//                                           ),
//                                           SizedBox(
//                                             height: 2.h,
//                                           ),
//                                           Text(
//                                             "dsdsd",
//                                             style: StyleUtility.soraRegular2F3034TextStyle
//                                                 .copyWith(
//                                                 color: ColorUtility.colorFBF8FF,
//                                                 fontSize: TextSizeUtility.textSize12.sp),
//                                           ),
//                                         ],
//                                       ),
//                                       Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//
//
//                                             "Transfer Time",
//                                             style: StyleUtility.soraRegular999999TextStyle
//                                                 .copyWith(
//                                                 fontSize: TextSizeUtility.textSize10.sp),
//                                           ),
//                                           SizedBox(
//                                             height: 2.h,
//                                           ),
//                                           Text(
//                                             "fdfd",
//                                             style: StyleUtility.soraRegular2F3034TextStyle
//                                                 .copyWith(
//                                                 color: ColorUtility.colorFBF8FF,
//                                                 fontSize: TextSizeUtility.textSize12.sp),
//                                           ),
//                                         ],
//                                       ),
//                                       Column(
//                                         crossAxisAlignment: CrossAxisAlignment.end,
//                                         children: [
//                                           Text(
//                                             "Amount",
//                                             style: StyleUtility.soraRegular999999TextStyle
//                                                 .copyWith(
//                                                 fontSize: TextSizeUtility.textSize10.sp),
//                                           ),
//                                           SizedBox(
//                                             height: 7.h,
//                                           ),
//                                           Text(
//                                             "200 MNT",
//                                             style: StyleUtility.soraRegular2F3034TextStyle
//                                                 .copyWith(
//                                                 color: ColorUtility.colorFBF8FF,
//                                                 fontSize: TextSizeUtility.textSize12.sp),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           )
//                         ])))));
//   }
// }
