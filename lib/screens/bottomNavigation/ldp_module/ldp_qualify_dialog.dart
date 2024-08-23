import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/snakbar_toast.dart';
import '../../../utilities/color_utility.dart';
import '../../../utilities/style_utility.dart';
import '../../../utilities/textfield.dart';
import '../../../widgets/buttons/button.dart';
import '../../../widgets/textfield/validations_field.dart';

Future<bool> showdialogLdpQualify(
    {required String subTitle,
      required GlobalKey<FormState> formKey,
      required TextEditingController mobileController,
      required TextEditingController addressController,
      required bool paymentOptionEnable,
      required RxBool disagreeBtnLoading,
      required RxBool agreeBtnLoading,
      required VoidCallback disAgreeBtnCallBack,
      required VoidCallback agreeBtnCallBack,
      required VoidCallback crossCallBack,
      required RxString selectedPaymentMethod}) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return PopScope(
        canPop: false,
        child: AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(10.sp).copyWith(bottom: 0.h),
          contentPadding: EdgeInsets.all(15.sp).copyWith(top: 0, bottom: 10.h),
          shape:
          RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          insetPadding: EdgeInsets.all(10.w),
          title: Center(
            child: Column(
              children: [
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.end,
                //   children: [
                //     InkWell(
                //       onTap: () {
                //         Get.back();
                //         crossCallBack();
                //       },
                //       child: Padding(
                //         padding: EdgeInsets.all(3.sp),
                //         child: Icon(
                //           Icons.close,
                //           color: Colors.white,
                //           size: 26.sp,
                //         ),
                //       ),
                //     )
                //   ],
                // ),
                // Text(
                //   "Congratulations!",
                //   style: StyleUtility.ts16white400SoroFBF8FF
                //       .copyWith(fontSize: 24.sp, fontWeight: FontWeight.w500),
                // ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Congratulations!",
                      style: StyleUtility.ts16white400SoroFBF8FF
                          .copyWith(
                        //  fontSize: 24.sp,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500),
                    ),

                    InkWell(
                      onTap: () {
                        Get.back();
                        crossCallBack();
                      },
                      child: Padding(
                        padding: EdgeInsets.all(3.sp),
                        child: Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 26.sp,
                        ),
                      ),
                    )
                  ],
                ),


                sizedboxheight(10),
                Divider(
                  color: ColorUtility.color999999.withOpacity(0.20),
                ),
              ],
            ),
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              width: double.infinity,
              //  height:  410.h,
              child: Form(
                key: formKey,
                child: Column(
                  //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(subTitle,
                        textAlign: TextAlign.left,
                        style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
                          color: ColorUtility.colorE8E8E8,
                          fontSize: 13.2.sp,
                        )),

                    SizedBox(
                      height: 16.h,
                    ),

                    Text(
                      // "Please fill your details if you want to attend the LDP Program",
                        "To confirm your interest in attending, please fill in your details below.",
                        textAlign: TextAlign.left,
                        style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
                          color: ColorUtility.colorE8E8E8,
                          fontSize: 13.2.sp,
                        )),
                    SizedBox(
                      height: 16.h,
                    ),
                    SimpleTextField(
                      inputTextHeader: "Mobile",
                      validators: validateMobile,
                      controller: mobileController,
                      hintText: "Enter MobileNumber",
                      inputTextHeaderStyle: ldpTextFieldStyle(),
                      inputTextStyle: ldpTextFieldStyle(),
                      lableStyle: ldpTextFieldStyle(),
                      hintStyle: ldpTextFieldStyle(),
                      textInputType: TextInputType.phone,
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    SimpleTextField(
                      inputTextHeader: "Postal Address",
                      controller: addressController,
                      validators: validateAddressName,
                      hintText: "Enter Postal Address",
                      inputTextHeaderStyle: ldpTextFieldStyle(),
                      inputTextStyle: ldpTextFieldStyle(),
                      lableStyle: ldpTextFieldStyle(),
                      hintStyle: ldpTextFieldStyle(),
                    ),

                    SizedBox(
                      height: 20.h,
                    ),

                    //dropdown for payment
                    paymentOptionEnable
                        ? Container(
                      margin: EdgeInsets.only(bottom: 20.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Payment option",
                            style: StyleUtility.soraRegularWhiteTextStyle
                                .copyWith(
                                fontSize:
                                TextSizeUtility.textSize16.sp,
                                fontWeight: FontWeight.w400),
                          ),

                          SizedBox(
                            height: 5.h,
                          ),

                          Obx(() {
                            return Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 0.h),
                              decoration: BoxDecoration(
                                // color: ColorUtility.bgColor, // Background color for the dropdown
                                borderRadius: BorderRadius.circular(4.r),
                                // Rounded corners
                                border: Border.all(
                                  color: ColorUtility.colorFBF8FF
                                      .withOpacity(0.30),
                                  width: 1.0, // Border width
                                ),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: selectedPaymentMethod.value,
                                  dropdownColor: ColorUtility.bgColor,
                                  items: [
                                    DropdownMenuItem(
                                      value: 'USDT',
                                      child: Text(
                                        'USDT',
                                        style: StyleUtility
                                            .ts16white400SoroFBF8FF
                                            .copyWith(
                                          color: ColorUtility.colorE8E8E8,
                                          fontSize: 13.2.sp,
                                        ),
                                      ),
                                    ),
                                    DropdownMenuItem(
                                      value: 'MNT',
                                      child: Text(
                                        'MNT',
                                        style: StyleUtility
                                            .ts16white400SoroFBF8FF
                                            .copyWith(
                                          color: ColorUtility.colorE8E8E8,
                                          fontSize: 13.2.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    selectedPaymentMethod.value = value!;
                                  },
                                  onTap: (){
                                    FocusScope.of(context).unfocus();
                                  },
                                  isExpanded: true,
                                  iconEnabledColor: Colors.white,
                                ),
                              ),
                            );
                          }),

                          // Obx(() {
                          //   return DropdownButton<String>(
                          //     value: selectedPaymentMethod.value,
                          //     dropdownColor: ColorUtility.bgColor,
                          //     items: [
                          //       DropdownMenuItem(
                          //         value: 'USDT',
                          //         child: Text(
                          //           'USDT',
                          //           style:
                          //           StyleUtility.ts16white400SoroFBF8FF.copyWith(
                          //             color: ColorUtility.colorE8E8E8,
                          //             fontSize: 13.2.sp,
                          //           ),
                          //         ),
                          //       ),
                          //       DropdownMenuItem(
                          //         value: 'MNT',
                          //         child: Text(
                          //           'MNT',
                          //           style:
                          //           StyleUtility.ts16white400SoroFBF8FF.copyWith(
                          //             color: ColorUtility.colorE8E8E8,
                          //             fontSize: 13.2.sp,
                          //           ),
                          //         ),
                          //       ),
                          //     ],
                          //     onChanged: (value) {
                          //       selectedPaymentMethod.value = value!;
                          //     },
                          //     isExpanded: true,
                          //     iconEnabledColor: Colors.white,
                          //   );
                          // }),
                        ],
                      ),
                    )
                        : const SizedBox(),

                    // action
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Obx(() => Button(
                          onPressed: () async {
                            if (!formKey.currentState!.validate()) return;
                            await removeFocusTwo();
                            agreeBtnCallBack();
                          },
                          isLoading: agreeBtnLoading.value,
                          buttonName: 'Agree & Save',
                          btnWidth: 120.w,
                          btnHeight: getHeight(0.045),
                          btnfontsize: 11.5.sp,
                          borderRadius: borderRadiuscircular(6.r),
                        )),
                        sizedboxWidth(10),
                        Obx(() => Button(
                          onPressed: () async {
                            //   if (!formKey.currentState!.validate()) return;
                            await removeFocusTwo();
                            disAgreeBtnCallBack();
                          },
                          isLoading: disagreeBtnLoading.value,
                          buttonName: 'Disagree',
                          btnWidth: 105.w,
                          btnHeight: getHeight(0.045),
                          btnfontsize: 11.5.sp,
                          borderRadius: borderRadiuscircular(6.r),
                        )),
                      ],
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );

  return showPopUp ?? false;
}

TextStyle ldpTextFieldStyle() {
  return StyleUtility.hintTextStyle.copyWith(fontSize: 14.sp);
}

Future<bool> showPaymentConfirmLdpDialog(
    {required String title,
      required RxBool payBtnLoading,
      required VoidCallback cancelBtnCallBack,
      required VoidCallback payBtnCallBack}) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return PopScope(
        canPop: false,
        child: AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(10.sp).copyWith(bottom: 0.h),
          contentPadding: EdgeInsets.all(15.sp).copyWith(top: 0, bottom: 10.h),
          shape:
          RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          insetPadding: EdgeInsets.all(10.w),
          title: Center(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Padding(
                        padding: EdgeInsets.all(3.sp),
                        child: Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 26.sp,
                        ),
                      ),
                    )
                  ],
                ),
                // Text(
                //   "Congratulations!",
                //   style: StyleUtility.ts16white400SoroFBF8FF
                //       .copyWith(fontSize: 24.sp, fontWeight: FontWeight.w500),
                // ),
                // sizedboxheight(10),
                // Divider(
                //   color: ColorUtility.color999999.withOpacity(0.20),
                // ),
              ],
            ),
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              width: double.infinity,
              //  height:  410.h,
              child: Column(
                //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    height: 35.h,
                  ),
                  Text(title,
                    textAlign: TextAlign.center,
                    style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
                      color: ColorUtility.colorE8E8E8,
                      fontSize: 13.2.sp,
                    ),

                  ),

                  SizedBox(
                    height: 35.h,
                  ),
                  // action
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Obx(() => Button(
                        onPressed: () async {
                          await removeFocusTwo();
                          payBtnCallBack();
                        },
                        isLoading: payBtnLoading.value,
                        buttonName: 'Pay Now',
                        btnWidth: 105.w,
                        btnHeight: getHeight(0.045),
                        btnfontsize: 11.5.sp,
                        borderRadius: borderRadiuscircular(6.r),
                      )),
                      sizedboxWidth(10),
                      Button(
                        onPressed: () async {
                          await removeFocusTwo();
                          cancelBtnCallBack();
                        },
                        buttonName: 'Cancel',
                        btnWidth: 105.w,
                        btnHeight: getHeight(0.045),
                        btnfontsize: 11.5.sp,
                        borderRadius: borderRadiuscircular(6.r),
                      )
                    ],
                  ),

                  SizedBox(
                    height: 16.h,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );

  return showPopUp ?? false;
}


Future<void> showConfirmDialog(  {required String title,
  required VoidCallback onYes}) async {
  await showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape:
        RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        content: SizedBox(
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Text(title,
                    textAlign: TextAlign.center,
                    style: StyleUtility.ts14white400Soro),
              ),
            ],
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: <Widget>[
          Button(
            onPressed: () {
              Navigator.pop(context);
              onYes();

            },
            buttonName: 'Yes',
            btnWidth: getWidth(0.15),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
          sizedboxWidth(10),
          Button(
            onPressed: () {
              Navigator.pop(context);
            },
            buttonName: 'No',
            btnWidth: getWidth(0.15),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
        ],
      );
    },
  );
}


Future<bool> showIosPaymentLdPDialogForOpenWeb({required String subTitle}
    ) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return PopScope(
        canPop: false,
        child: AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(10.sp).copyWith(bottom: 0.h),
          contentPadding: EdgeInsets.all(15.sp).copyWith(top: 0, bottom: 10.h),
          shape:
          RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          insetPadding: EdgeInsets.all(10.w),
          title: Center(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Congratulations!",
                      style: StyleUtility.ts16white400SoroFBF8FF
                          .copyWith(
                        //  fontSize: 24.sp,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500),
                    ),

                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Padding(
                        padding: EdgeInsets.all(3.sp),
                        child: Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 26.sp,
                        ),
                      ),
                    )
                  ],
                ),
                // Text(
                //   "Congratulations!",
                //   style: StyleUtility.ts16white400SoroFBF8FF
                //       .copyWith(fontSize: 24.sp, fontWeight: FontWeight.w500),
                // ),
                sizedboxheight(10),
                Divider(
                  color: ColorUtility.color999999.withOpacity(0.20),
                ),
              ],
            ),
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              width: double.infinity,
              //  height:  410.h,
              child: Column(
                //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(subTitle,
                      textAlign: TextAlign.left,
                      style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
                        color: ColorUtility.colorE8E8E8,
                        fontSize: 13.2.sp,
                      )),

                  SizedBox(
                    height: 16.h,
                  ),

                  // Text(
                  //     "To proceed, please switch back to StepMint.io, connect your wallet, and continue to the payment option.",
                  //     textAlign: TextAlign.left,
                  //     style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
                  //       color: ColorUtility.colorE8E8E8,
                  //       fontSize: 13.2.sp,
                  //     )),
                  RichText(
                      text: TextSpan(
                        // text: ' ${controller.walletStatisticsMap.value.mainBalance}',
                        text: 'To proceed, please switch back to',

                        style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
                          color: ColorUtility.colorE8E8E8,
                          fontSize: 13.2.sp,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: ' StepMint.io, ',
                            style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
                              color: ColorUtility.color5C65E1,
                              fontSize: 13.2.sp,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () async {
                                AppLogger.logD("tapped");
                                await Clipboard.setData(ClipboardData(text: "StepMint.io"));
                                showToast("Copied StepMint.io", color: Colors.green);
                              },
                          ),

                          TextSpan(
                            text: 'connect your wallet, and continue to the payment option.',
                            style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
                              color: ColorUtility.colorE8E8E8,
                              fontSize: 13.2.sp,
                            ),),

                        ],
                      )),
                  SizedBox(
                    height: 16.h,
                  ),

                ],
              ),
            ),
          ),
        ),
      );
    },
  );

  return showPopUp ?? false;
}









