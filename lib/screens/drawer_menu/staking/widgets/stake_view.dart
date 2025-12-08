import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/staking/staking_controller.dart';
import 'package:step_app/screens/drawer_menu/staking/widgets/stake_plan_list_view.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/checkbox.dart';
import 'package:step_app/widgets/custom_html_widget.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class StakeView extends StatelessWidget {
  final StakingController controller;

  const StakeView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return controller.isLoading.value
          ? Container()
          : Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.w),
                border: Border.all(
                  color: ColorUtility.colorFFFFF.withValues(alpha: 0.2),
                  width: 2.0,
                ),
                gradient: LinearGradient(
                  colors: ColorUtility.borderButtonColor,
                ),
              ),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    Text(
                      "Vesting Balance",
                      style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                        fontSize: 24.sp,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Balance: ",
                          style: StyleUtility.soraRegular999999TextStyle
                              .copyWith(fontSize: 14.sp),
                        ),
                        Text(
                          "${controller.stakingModel.value.data?.vestingBalance ?? ""} ${AppStrings.coinName}",
                          style: StyleUtility.soraRegular999999TextStyle
                              .copyWith(
                                fontSize: 14.sp,
                                color: ColorUtility.colorFFFFF,
                              ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          CommonMethod.deviceTypeIsIos()
                              ? AppStrings.coinName
                              : "Amount",
                          style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                            fontSize: 16.sp,
                          ),
                        ),
                        Text(
                          "Balance: ${controller.stakingModel.value.data?.vestingBalance ?? "0.00"} ${AppStrings.coinName} ",
                          style: StyleUtility.soraRegular999999TextStyle
                              .copyWith(
                                fontSize: 14.sp,
                                color: ColorUtility.colorE8E8E8,
                              ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    Container(
                      alignment: Alignment.center,
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: controller.amountController,
                              textAlign: TextAlign.start,
                              maxLines: 1,
                              style: StyleUtility.inputTextStyle,
                              textAlignVertical: TextAlignVertical.center,
                              readOnly: false,
                              validator: validateVestingAmountrequired,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: (val) {},
                              decoration: InputDecoration(
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.never,
                                contentPadding: EdgeInsets.only(
                                  left: 10.w,
                                  top: 2.h,
                                  right: 10.w,
                                ),
                                filled: true,
                                fillColor: Colors.transparent,
                                hintStyle: StyleUtility.hintTextStyle,
                                hintText: CommonMethod.deviceTypeIsIos()
                                    ? "Enter ${AppStrings.coinName}"
                                    : "Enter Amount",
                                labelStyle: StyleUtility.hintTextStyle,
                                suffixIcon: InkWell(
                                  onTap: () {
                                    controller.amountController.text =
                                        apiPeramInt(
                                          controller
                                                  .stakingModel
                                                  .value
                                                  .data
                                                  ?.vestingBalance ??
                                              "0",
                                        ).toString();
                                  },
                                  child: Container(
                                    width: 83.w,
                                    height: 20.h,
                                    alignment: Alignment.center,
                                    padding: EdgeInsets.all(4.0),
                                    margin: EdgeInsets.all(8.w),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4.0),
                                      color: ColorUtility.colorFBF8FF,
                                    ),
                                    child: Text(
                                      "Max",
                                      style: StyleUtility.ts14white400Soro
                                          .copyWith(
                                            color: ColorUtility.color0D0D0E,
                                          ),
                                    ),
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4.r),
                                  borderSide: BorderSide(
                                    color: ColorUtility.colorFBF8FF.withValues(
                                      alpha: 0.30,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                disabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide: BorderSide(
                                    color: ColorUtility.colorFBF8FF.withValues(
                                      alpha: 0.30,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4.r),
                                  borderSide: BorderSide(
                                    color: ColorUtility.colorFBF8FF.withValues(
                                      alpha: 0.30,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4.r),
                                  borderSide: BorderSide(
                                    color: ColorUtility.colorFBF8FF.withValues(
                                      alpha: 0.30,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4.r),
                                  borderSide: BorderSide(
                                    color: ColorUtility.colorFBF8FF.withValues(
                                      alpha: 0.30,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4.r),
                                  borderSide: BorderSide(
                                    color: ColorUtility.color999999,
                                  ),
                                ),
                                focusColor: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15.h),
                    StakePlanListView(controller: controller),
                    SizedBox(height: 15.h),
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
                              style: StyleUtility.soraRegularWhiteTextStyle
                                  .copyWith(
                                    fontSize: TextSizeUtility.textSize13.sp,
                                  ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "Terms & Conditions",
                                  style: StyleUtility.soraRegularWhiteTextStyle
                                      .copyWith(
                                        fontSize: TextSizeUtility.textSize13.sp,
                                        decoration: TextDecoration.underline,
                                        color: ColorUtility.color5C65E1,
                                        decorationColor:
                                            ColorUtility.color5C65E1,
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
                    SizedBox(height: 15.h),
                    CustomButton(
                      buttonText: "Stake Now",
                      isLoading: controller.isBtnLoading.value,
                      onTap: () {
                        if (controller.formKey.currentState!.validate()) {
                          if (controller.termCondCheckBox.value == true) {
                            final selectedIndex = controller.selectIndex.value;
                            final selectedPlan = controller
                                .stakingModel
                                .value
                                .data
                                ?.stakingPlans?[selectedIndex];
                            if (selectedPlan != null &&
                                selectedPlan.status == 1) {
                              controller.submitStakingApi(selectedPlan.id);
                            } else {
                              AppNotifier.showErrorSnackBar(
                                message: "Please select stack plan",
                              );
                            }
                          } else {
                            AppNotifier.showErrorSnackBar(
                              message:
                                  AppStrings.toastPleaseCheckTermsConditions,
                            );
                          }
                        }
                      },
                    ),
                    SizedBox(height: 5.h),
                    CustomHtmlWidget(
                      data: controller.stakingModel.value.data?.terms ?? "",
                    ),
                  ],
                ),
              ),
            );
    });
  }
}
