// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

import '../../../../helper/database_helper.dart';

class SignUpIosController extends GetxController {
  RxBool isLoading = false.obs;

  GlobalKey<FormState> signupformKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  TextEditingController walletAddressController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController cnfPasswordController = TextEditingController();
  TextEditingController referralIdController = TextEditingController();

  RxBool obscureTextPass1 = true.obs;
  RxBool obscureTextPass2 = true.obs;

  Future<void> signupBtnClick() async {
    if (!signupformKey.currentState!.validate()) return;

    await removeFocusTwo();

    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "bnb_address": walletAddressController.text,
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
      "confirm_password": cnfPasswordController.text.trim(),
      "referral_address": referralIdController.text.trim(),
      "termscondition": true
    };

    printDebugCustom('signup raw data==>$rawData');

    final Map res = await NetworkCalls.userRegister(rawData);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
//-- login
      await loginDirctWithEmail();
//
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  // login

  Future<void> loginDirctWithEmail() async {
    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
    };

    final Map res = await NetworkCalls.apploginwithemail(rawData);

    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: msg);

      final UserController userController = Get.find();
      await userController.setUserData(res['data'] ?? {});
      var records = res["data"]["logs"];
      DatabaseHelper databaseHelper = DatabaseHelper();

      await databaseHelper.insertAllRecordsOnLogin(records);
      resetVariable();
      if (userController.userData.value.countryId == -1 ||
          userController.userData.value.countryId == 0) {
        Routes.selectCountryScreen();
        isLoading.value = false;
        return;
      }

      Routes.bottomBarScreen();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    obscureTextPass1.value = true;
    obscureTextPass2.value = true;
    emailController.clear();
    passwordController.clear();
    walletAddressController.clear();
    cnfPasswordController.clear();
    referralIdController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    obscureTextPass1.close();
    obscureTextPass2.close();
    emailController.dispose();
    walletAddressController.dispose();
    passwordController.dispose();
    cnfPasswordController.dispose();
    referralIdController.dispose();
  }
}
