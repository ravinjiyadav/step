import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import '../../../../utilities/style_utility.dart';
import '../../../widgets/textfield/textfield.dart';
import '../../../../widgets/buttons/custom_button.dart';
import '../../../../widgets/textfield/validations_field.dart';
import 'change_password_controller.dart';

Widget loginHeaderTextChangePassword() {
  return Text(
    "Reset Password",
    textAlign: TextAlign.center,
    style: StyleUtility.headerTextStyle
        .copyWith(fontSize: 20.sp, fontWeight: FontWeight.w600),
  );
}

Widget passwordTextFieldChangePassword(ChangePasswordController controller) {
  return Obx(() => BlacktextField(
            title: "Password",
            controller: controller.passwordController,
            validators: validaterequiredPass,
            hintText: AppStrings.hintAstrik,
            suffixImage: 'password',
            passwordObscure: controller.obscureTextPass1.value,
            onTapObscure: () {
              controller.obscureTextPass1.value =
                  !controller.obscureTextPass1.value;
              controller.update();
            },
          )

      // SimpleTextField(
      //       inputTextHeader: "Password",
      //       validators: validatePassword,
      //       controller: controller.passwordController,
      //       hintText: AppStrings.hintEnterPassword,
      //       suffixImageShow: true,
      //       obscureTextPass: controller.obscureTextPass1.value,
      //       onPrefixIconTap: () {
      //         controller.obscureTextPass1.value =
      //             !controller.obscureTextPass1.value;
      //       },
      //     )

      );
}

Widget cnfPasswordTextFieldChangePassword(ChangePasswordController controller) {
  return Obx(() => BlacktextField(
        title: "Confirm Password",
        controller: controller.cnfPasswordController,
        validators: (val) {
          return validateCnfPassword(
              controller.passwordController.text,
              controller.cnfPasswordController.text);
        },
        hintText: AppStrings.hintAstrik,
        suffixImage: 'password',
        passwordObscure: controller.obscureTextPass2.value,
        onTapObscure: () {
          controller.obscureTextPass2.value =
              !controller.obscureTextPass2.value;
          controller.update();
        },
      )
  // SimpleTextField(
  //       inputTextHeader: "Confirm Password",
  //       validators: (val) {
  //         return validateCnfPassword(controller.passwordController.text,
  //             controller.cnfPasswordController.text);
  //       },
  //       controller: controller.cnfPasswordController,
  //       hintText: AppStrings.hintEnterConfirmPassword,
  //       suffixImageShow: true,
  //       obscureTextPass: controller.obscureTextPass2.value,
  //       onPrefixIconTap: () {
  //         controller.obscureTextPass2.value =
  //             !controller.obscureTextPass2.value;
  //       },
  //     )
      );
}

Widget connectWalletBtnChangePassword(
    BuildContext context, ChangePasswordController controller) {
  return CustomButton(
    buttonText: AppStrings.buttonSubmit,
    onTap: () async {
      await controller.changePasswordBtnClick(context);
    },
  );
}
