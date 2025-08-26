import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/migrate/widgets/amount_input_field.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/checkbox.dart';
import 'package:step_app/widgets/custom_html_widget.dart';
import 'package:step_app/widgets/textfield/textfield.dart';
import '../../../../../utilities/text_size_utility.dart';
import '../migrate_controller.dart';

class MigrateWidget extends StatelessWidget {
  final MigrateController controller;

  const MigrateWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(10.w),
        margin: EdgeInsets.symmetric(vertical: 25.h,horizontal: 16.w),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.w),
          gradient: LinearGradient(colors: ColorUtility.borderButtonColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),
            Text(
              "Migrate Token",
              style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                fontSize: 22.sp,
              ),
            ),

            SizedBox(height: 25.h),
            SimpleTextField(
              controller: controller.withdrawAddressController,
              readOnly: true,
              hintText: AppStrings.hintEnterWalletAddress,
              inputTextHeader: "Withdraw Address",
              inputTextStyle: StyleUtility.inputTextStyle.copyWith(
                fontSize: TextSizeUtility.textSize10.sp,
              ),
              maxLine: 2,
            ),
            SizedBox(height: 25.h),
            AmountInputField(controller: controller),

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
                      style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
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
                                decorationColor: ColorUtility.color5C65E1,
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
                SizedBox(width: 25.w),
              ],
            ),

            SizedBox(height: 20.h),

            migrateBtn(controller),
            SizedBox(height: 20.h),

            SizedBox(height: 10.h),
            textNote(controller),

          ],
        ),
      ),
    );
  }

  Widget migrateBtn(MigrateController controller) {
    return Obx(
      () => CustomButton(
        onTap: () {
        // controller.migrateBtnClick();
        },
        isLoading: controller.isMigrateLoading.value,
        buttonText: AppStrings.buttonMigrate,
      ),
    );
  }

  Widget textNote(MigrateController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          controller.withdrawalInfo.value.note ?? "",
          style: StyleUtility.soraSemiBoldWhiteTextStyle.copyWith(
            fontSize: TextSizeUtility.textSize14.sp,
          ),
        ),
        SizedBox(height: 2),
        CustomHtmlWidget(
          data: controller.withdrawalInfo.value.withdrawalLimitMsg ?? "",
        ),
      ],
    );
  }
}
