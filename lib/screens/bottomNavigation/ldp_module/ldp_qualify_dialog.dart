import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/const_funtions.dart';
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
    required VoidCallback agreeBtnCallBack}) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return PopScope(
        canPop: false,
        child: AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(10.sp).copyWith(bottom: 0.h),
          contentPadding: EdgeInsets.all(paymentOptionEnable ? 10.sp : 15.sp)
              .copyWith(top: 0, bottom: 10.h),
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
                Text(
                  "Congratulations!",
                  style: StyleUtility.ts16white400SoroFBF8FF
                      .copyWith(fontSize: 24.sp, fontWeight: FontWeight.w500),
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
              height: paymentOptionEnable ? 460.h : 410.h,
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(subTitle,
                        textAlign: TextAlign.left,
                        style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
                          color: ColorUtility.colorE8E8E8,
                          fontSize: 13.2.sp,
                        )),
                    // sizedboxheight(16),
                    SimpleTextField(
                      inputTextHeader: "Mobile",
                      validators: validateMobile,
                      controller: mobileController,
                      hintText: "Enter Your Mobile",
                      inputTextHeaderStyle: ldpTextFieldStyle(),
                      inputTextStyle: ldpTextFieldStyle(),
                      lableStyle: ldpTextFieldStyle(),
                      hintStyle: ldpTextFieldStyle(),
                      textInputType: TextInputType.phone,
                    ),

                    SimpleTextField(
                      inputTextHeader: "Address",
                      controller: addressController,
                      validators: validateAddressName,
                      hintText: "Enter Address",
                      inputTextHeaderStyle: ldpTextFieldStyle(),
                      inputTextStyle: ldpTextFieldStyle(),
                      lableStyle: ldpTextFieldStyle(),
                      hintStyle: ldpTextFieldStyle(),
                    ),

                    // action
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Obx(() => Button(
                              onPressed: () async {
                                if (!formKey.currentState!.validate()) return;
                                await removeFocusTwo();
                                agreeBtnCallBack();
                              },
                              isLoading: agreeBtnLoading.value,
                              buttonName: 'Agree',
                              btnWidth: 105.w,
                              btnHeight: getHeight(0.045),
                              btnfontsize: 11.5.sp,
                              borderRadius: borderRadiuscircular(6.r),
                            )),
                        sizedboxWidth(10),
                        Obx(() => Button(
                              onPressed: () async {
                                if (!formKey.currentState!.validate()) return;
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
                    )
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
